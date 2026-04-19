import React from 'react';
import { NavLink } from 'react-router-dom';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import {
    faChartLine, faUserGraduate, faChalkboardTeacher, faSchool,
    faUsersCog, faCalendarCheck, faBusAlt, faFileInvoiceDollar,
    faClipboardList, faBoxes, faTools, faTimes, faUserShield
} from '@fortawesome/free-solid-svg-icons';
import { useAuth } from '../../context/AuthContext';

const Sidebar = ({ collapsed, showMobile, toggleMobileSidebar }) => {
    const { hasPermission } = useAuth();

    const menuItems = [
        { name: 'Dashboard', path: '/dashboard', icon: faChartLine, permission: null },
        { name: 'Academic Classes', path: '/classes', icon: faSchool, permission: null },
        { name: 'Student Directory', path: '/students', icon: faUserGraduate, permission: 'STUDENT_VIEW' },
        { name: 'Faculty Members', path: '/teachers', icon: faChalkboardTeacher, permission: 'TEACHER_VIEW' },
        { name: 'Staff Management', path: '/staff', icon: faUsersCog, permission: 'USER_MANAGE' },
        { name: 'Attendance', path: '/attendance', icon: faCalendarCheck, permission: 'ATTENDANCE_VIEW' },
        { name: 'Finance & Fees', path: '/fees', icon: faFileInvoiceDollar, permission: 'FEE_VIEW' },
        { name: 'Examinations', path: '/exams', icon: faClipboardList, permission: 'EXAM_VIEW' },
        { name: 'Transport', path: '/transport', icon: faBusAlt, permission: 'TRANSPORT_VIEW' },
        { name: 'Inventory', path: '/inventory', icon: faBoxes, permission: 'INVENTORY_VIEW' },
    ];

    return (
        <>
            <div className={`sidebar ${collapsed ? 'collapsed' : ''} ${showMobile ? 'show' : ''}`}>
                <div className="sidebar-header">
                    <div className="d-flex align-items-center gap-3">
                        <div className="bg-white rounded-circle d-flex align-items-center justify-content-center" style={{ width: '32px', height: '32px' }}>
                            <FontAwesomeIcon icon={faUserShield} className="text-primary" />
                        </div>
                        {!collapsed && (
                            <span className="sidebar-brand">
                                SMART<span className="text-info">PATHSHALA</span>
                            </span>
                        )}
                    </div>

                    <button
                        className="btn btn-link d-lg-none text-white p-0 ms-auto"
                        onClick={toggleMobileSidebar}
                    >
                        <FontAwesomeIcon icon={faTimes} />
                    </button>
                </div>

                <div className="sidebar-nav">
                    <div className="px-3 mb-2 small text-uppercase opacity-50 fw-bold d-none d-lg-block" style={{ fontSize: '0.65rem', letterSpacing: '0.1em' }}>
                        {!collapsed && 'Main Navigation'}
                    </div>
                    {menuItems.map((item, index) => {
                        if (item.permission && !hasPermission(item.permission)) {
                            return null;
                        }

                        return (
                            <NavLink
                                key={index}
                                to={item.path}
                                className={({ isActive }) => isActive ? "nav-link active" : "nav-link"}
                                onClick={() => { if (window.innerWidth < 992) toggleMobileSidebar(); }}
                            >
                                <div className="nav-icon">
                                    <FontAwesomeIcon icon={item.icon} />
                                </div>
                                <span className="nav-text">{item.name}</span>
                            </NavLink>
                        );
                    })}
                </div>
            </div>
        </>
    );
};

export default Sidebar;
