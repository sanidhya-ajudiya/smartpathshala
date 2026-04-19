import React, { useState, useMemo } from 'react';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import {
    faSearch, faFileCsv, faSort, faSortUp, faSortDown,
    faChevronLeft, faChevronRight
} from '@fortawesome/free-solid-svg-icons';
import Button from './Button';

const DataTable = ({
    columns,
    data,
    loading = false,
    emptyMessage = 'No matching records found in the database.',
    title = '',
    actions = null,
    enableSearch = true,
    enableExport = true,
    pagination = true,
    itemsPerPageOptions = [10, 25, 50]
}) => {
    const [searchTerm, setSearchTerm] = useState('');
    const [currentPage, setCurrentPage] = useState(1);
    const [itemsPerPage, setItemsPerPage] = useState(itemsPerPageOptions[0]);
    const [sortConfig, setSortConfig] = useState({ key: null, direction: 'asc' });

    const requestSort = (key) => {
        let direction = 'asc';
        if (sortConfig.key === key && sortConfig.direction === 'asc') {
            direction = 'desc';
        }
        setSortConfig({ key, direction });
    };

    const processedData = useMemo(() => {
        let filtered = [...data];
        if (searchTerm) {
            const lowerTerm = searchTerm.toLowerCase();
            filtered = filtered.filter(item =>
                Object.values(item).some(val =>
                    String(val).toLowerCase().includes(lowerTerm)
                )
            );
        }
        if (sortConfig.key) {
            filtered.sort((a, b) => {
                const aVal = a[sortConfig.key];
                const bVal = b[sortConfig.key];
                if (aVal < bVal) return sortConfig.direction === 'asc' ? -1 : 1;
                if (aVal > bVal) return sortConfig.direction === 'asc' ? 1 : -1;
                return 0;
            });
        }
        return filtered;
    }, [data, searchTerm, sortConfig]);

    const totalPages = Math.ceil(processedData.length / itemsPerPage);
    const startIndex = (currentPage - 1) * itemsPerPage;
    const paginatedData = pagination ? processedData.slice(startIndex, startIndex + itemsPerPage) : processedData;

    const exportCSV = () => {
        const headers = columns.map(col => col.header).join(',');
        const rows = processedData.map(row =>
            columns.map(col => {
                let cell = row[col.accessor];
                return typeof cell === 'string' && cell.includes(',') ? `"${cell}"` : cell;
            }).join(',')
        );
        const blob = new Blob([[headers, ...rows].join("\n")], { type: 'text/csv;charset=utf-8;' });
        const link = document.createElement("a");
        link.href = URL.createObjectURL(blob);
        link.download = `${title.toLowerCase().replace(/\s+/g, '_')}_export.csv`;
        link.click();
    };

    if (loading) {
        return (
            <div className="card shadow-classic border-0">
                <div className="card-body p-5 text-center">
                    <div className="spinner-border text-primary spinner-border-sm" role="status"></div>
                    <div className="mt-2 text-xs font-semibold text-muted">SYNCHRONIZING RECORDS...</div>
                </div>
            </div>
        );
    }

    return (
        <div className="card shadow-classic border-0 bg-white">
            <div className="card-header bg-white border-bottom p-3 d-flex flex-column flex-md-row justify-content-between align-items-md-center gap-3">
                <div className="d-flex align-items-center gap-3">
                    {title && <h6 className="mb-0 font-semibold text-primary">{title.toUpperCase()}</h6>}
                    <div className="d-flex align-items-center display-none d-md-flex">
                        <span className="text-xs text-muted me-2 font-semibold">VIEWS:</span>
                        <select
                            className="form-select form-select-sm border shadow-none"
                            style={{ width: '70px', fontSize: '11px', fontWeight: 'bold' }}
                            value={itemsPerPage}
                            onChange={(e) => { setItemsPerPage(Number(e.target.value)); setCurrentPage(1); }}
                        >
                            {itemsPerPageOptions.map(opt => <option key={opt} value={opt}>{opt}</option>)}
                        </select>
                    </div>
                </div>
                <div className="d-flex align-items-center gap-2">
                    {enableSearch && (
                        <div className="input-group input-group-sm" style={{ maxWidth: '200px' }}>
                            <span className="input-group-text bg-white border-end-0"><FontAwesomeIcon icon={faSearch} className="text-muted" /></span>
                            <input
                                type="text"
                                className="form-control border-start-0"
                                placeholder="Search records..."
                                value={searchTerm}
                                onChange={(e) => setSearchTerm(e.target.value)}
                            />
                        </div>
                    )}
                    {enableExport && (
                        <Button variant="outline-secondary" size="sm" onClick={exportCSV} className="bg-white">
                            <FontAwesomeIcon icon={faFileCsv} className="me-2" /> EXPORT
                        </Button>
                    )}
                    {actions}
                </div>
            </div>

            <div className="table-responsive">
                <table className="table table-hover align-middle mb-0">
                    <thead>
                        <tr>
                            {columns.map((col, idx) => (
                                <th
                                    key={idx}
                                    className={`py-3 px-3 border-bottom font-semibold text-muted text-xs text-uppercase ${col.sortable ? 'cursor-pointer' : ''} ${col.className || ''}`}
                                    onClick={() => col.sortable && requestSort(col.accessor)}
                                >
                                    {col.header}
                                    {col.sortable && (
                                        <span className="ms-2 opacity-50">
                                            {sortConfig.key === col.accessor ? 
                                                (sortConfig.direction === 'asc' ? <FontAwesomeIcon icon={faSortUp} /> : <FontAwesomeIcon icon={faSortDown} />) : 
                                                <FontAwesomeIcon icon={faSort} />
                                            }
                                        </span>
                                    )}
                                </th>
                            ))}
                        </tr>
                    </thead>
                    <tbody className="border-0">
                        {paginatedData.length > 0 ? (
                            paginatedData.map((row, rowIdx) => (
                                <tr key={row.id || rowIdx}>
                                    {columns.map((col, colIdx) => (
                                        <td key={colIdx} className={`px-3 py-3 text-sm ${col.className || ''}`}>
                                            {col.render ? col.render(row) : (row[col.accessor] || <span className="text-muted italic opacity-50">-</span>)}
                                        </td>
                                    ))}
                                </tr>
                            ))
                        ) : (
                            <tr>
                                <td colSpan={columns.length} className="text-center py-5 text-muted">
                                    <div className="text-sm font-semibold opacity-50">{emptyMessage}</div>
                                </td>
                            </tr>
                        )}
                    </tbody>
                </table>
            </div>

            {pagination && totalPages > 1 && (
                <div className="card-footer bg-white border-top py-3 d-flex flex-column flex-sm-row justify-content-between align-items-center gap-3">
                    <span className="text-xs text-muted font-semibold uppercase">
                        RECORD {startIndex + 1} TO {Math.min(startIndex + itemsPerPage, processedData.length)} OF {processedData.length}
                    </span>
                    <div className="d-flex align-items-center gap-2">
                        <button
                            className="btn btn-sm btn-outline-secondary py-1 px-3 border"
                            style={{ borderRadius: '4px' }}
                            onClick={() => setCurrentPage(prev => Math.max(prev - 1, 1))}
                            disabled={currentPage === 1}
                        >
                            <FontAwesomeIcon icon={faChevronLeft} className="me-2" /> PREV
                        </button>
                        <div className="d-flex align-items-center gap-1">
                            {[...Array(totalPages)].map((_, i) => {
                                if (i + 1 === currentPage || i + 1 === 1 || i + 1 === totalPages || (i + 1 >= currentPage - 1 && i + 1 <= currentPage + 1)) {
                                    return (
                                        <button
                                            key={i}
                                            className={`btn btn-sm ${currentPage === i + 1 ? 'btn-primary' : 'btn-light border'} px-2 py-1`}
                                            style={{ minWidth: '32px', borderRadius: '4px', fontSize: '11px', fontWeight: 'bold' }}
                                            onClick={() => setCurrentPage(i + 1)}
                                        >
                                            {i + 1}
                                        </button>
                                    );
                                }
                                if (i + 1 === currentPage - 2 || i + 1 === currentPage + 2) return <span key={i} className="text-muted">...</span>;
                                return null;
                            })}
                        </div>
                        <button
                            className="btn btn-sm btn-outline-secondary py-1 px-3 border"
                            style={{ borderRadius: '4px' }}
                            onClick={() => setCurrentPage(prev => Math.min(prev + 1, totalPages))}
                            disabled={currentPage === totalPages}
                        >
                            NEXT <FontAwesomeIcon icon={faChevronRight} className="ms-2" />
                        </button>
                    </div>
                </div>
            )}
        </div>
    );
};

export default DataTable;
