import React, { useState, useEffect } from 'react';
import classService from '../services/classService';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faPlus, faEdit, faTrash, faChalkboard, faLayerGroup } from '@fortawesome/free-solid-svg-icons';
import PageHeader from '../components/UI/PageHeader';
import DataTable from '../components/UI/DataTable';
import Button from '../components/UI/Button';
import Input from '../components/UI/Input';
import Select from '../components/UI/Select';
import Modal from '../components/UI/Modal';
import Badge from '../components/UI/Badge';
import { showSuccess, showError, confirmDelete } from '../utils/sweetalert';

const Classes = () => {
    const [classes, setClasses] = useState([]);
    const [loading, setLoading] = useState(true);
    const [showModal, setShowModal] = useState(false);
    const [currentClass, setCurrentClass] = useState(null);
    const [submitLoading, setSubmitLoading] = useState(false);

    // Form State
    const [formData, setFormData] = useState({
        name: '',
        level: 'Primary'
    });

    useEffect(() => {
        fetchClasses();
    }, []);

    const fetchClasses = async () => {
        try {
            setLoading(true);
            const data = await classService.getAllClasses();
            setClasses(data.data);
        } catch (error) {
            console.error('Error fetching classes:', error);
            showError('Sync Error', 'Failed to fetch class registry.');
        } finally {
            setLoading(false);
        }
    };

    const handleClose = () => {
        setShowModal(false);
        setCurrentClass(null);
        setFormData({ name: '', level: 'Primary' });
    };

    const handleShow = (cls = null) => {
        if (cls) {
            setCurrentClass(cls);
            setFormData({ 
                name: cls.name || '',
                level: cls.level || 'Primary'
            });
        }
        setShowModal(true);
    };

    const handleInputChange = (e) => {
        const { name, value } = e.target;
        setFormData(prev => ({ ...prev, [name]: value }));
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setSubmitLoading(true);
        try {
            if (currentClass) {
                await classService.updateClass(currentClass.id, formData);
                showSuccess('Updated!', 'Class information has been modified.');
            } else {
                await classService.createClass(formData);
                showSuccess('Created!', 'New class has been added to the system.');
            }
            fetchClasses();
            handleClose();
        } catch (error) {
            showError('Task Failed', 'System encountered an error while saving class details.');
        } finally {
            setSubmitLoading(false);
        }
    };

    const handleDelete = async (id) => {
        const result = await confirmDelete(
            'Confirm Deletion',
            'Are you sure you want to delete this class? This may affect associated students and sections.'
        );

        if (result.isConfirmed) {
            try {
                await classService.deleteClass(id);
                showSuccess('Deleted', 'Class has been removed from the database.');
                fetchClasses();
            } catch (error) {
                showError('Deletion Failed', 'Ensure no students or sections are linked to this class.');
            }
        }
    };

    const columns = [
        {
            header: 'ID',
            accessor: 'id',
            sortable: true,
            render: (row) => <span className="text-muted small fw-bold">#{row.id}</span>
        },
        {
            header: 'Class Name',
            accessor: 'name',
            sortable: true,
            render: (row) => (
                <div className="d-flex align-items-center">
                    <div className="bg-info-soft text-info rounded-3 d-flex align-items-center justify-content-center me-3" style={{ width: '40px', height: '40px' }}>
                        <FontAwesomeIcon icon={faChalkboard} />
                    </div>
                    <div className="fw-bold text-dark">{row.name}</div>
                </div>
            )
        },
        {
            header: 'Level',
            accessor: 'level',
            sortable: true,
            render: (row) => {
                const variant = row.level === 'Primary' ? 'success' : row.level === 'Secondary' ? 'primary' : 'warning';
                return (
                    <Badge variant={variant}>
                        {row.level?.toUpperCase()}
                    </Badge>
                );
            }
        },
        {
            header: 'Actions',
            className: 'text-end',
            render: (row) => (
                <div className="d-flex justify-content-end gap-2">
                    <Button variant="light" size="sm" onClick={() => handleShow(row)}>
                        <FontAwesomeIcon icon={faEdit} className="text-primary" />
                    </Button>
                    <Button variant="light" size="sm" onClick={() => handleDelete(row.id)}>
                        <FontAwesomeIcon icon={faTrash} className="text-danger" />
                    </Button>
                </div>
            )
        }
    ];

    return (
        <div className="container-fluid transition-fade">
            <PageHeader
                title="CLASS MANAGEMENT"
                subtitle="Organize and manage school grades/classes for academic administration."
                breadcrumbs={[{ text: 'Classes', link: '/classes' }]}
                action={
                    <Button icon={<FontAwesomeIcon icon={faPlus} />} onClick={() => handleShow()}>
                        ADD NEW CLASS
                    </Button>
                }
            />

            <div className="row">
                <div className="col-12">
                    <DataTable
                        columns={columns}
                        data={classes}
                        loading={loading}
                        title="ACADEMIC CLASSES"
                        enableSearch={true}
                        pagination={true}
                    />
                </div>
            </div>

            <Modal
                show={showModal}
                onHide={handleClose}
                title={currentClass ? 'EDIT CLASS' : 'DEFINE NEW CLASS'}
            >
                <form onSubmit={handleSubmit}>
                    <div className="row g-3">
                        <div className="col-12 mb-2">
                            <div className="d-flex align-items-center mb-3">
                                <FontAwesomeIcon icon={faLayerGroup} className="text-primary me-2" />
                                <h6 className="mb-0 fw-bold">Class Details</h6>
                            </div>
                            <Input
                                label="Class Name (e.g. Class 1, Grade 10) *"
                                name="name"
                                value={formData.name}
                                onChange={handleInputChange}
                                placeholder="Enter class name"
                                required
                            />
                        </div>
                        <div className="col-12 mb-2">
                            <Select
                                label="Class Level *"
                                name="level"
                                value={formData.level}
                                onChange={handleInputChange}
                                options={[
                                    { label: 'Primary (1-8)', value: 'Primary' },
                                    { label: 'Secondary (9-10)', value: 'Secondary' },
                                    { label: 'High Secondary (11-12)', value: 'High Secondary' }
                                ]}
                                required
                            />
                        </div>
                    </div>
                    <div className="d-flex justify-content-end gap-2 mt-4">
                        <Button variant="light" onClick={handleClose}>CANCEL</Button>
                        <Button type="submit" loading={submitLoading}>
                            {currentClass ? 'SAVE CHANGES' : 'CREATE CLASS'}
                        </Button>
                    </div>
                </form>
            </Modal>
        </div>
    );
};

export default Classes;
