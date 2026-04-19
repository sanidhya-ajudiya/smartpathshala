import React from 'react';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faBars, faSignOutAlt, faUserCircle, faSearch, faBell, faChevronDown, faUserTie } from '@fortawesome/free-solid-svg-icons';
import { useAuth } from '../../context/AuthContext';
import { useNavigate, Link } from 'react-router-dom';
import { confirmAction } from '../../utils/sweetalert';

const Navbar = ({ toggleSidebar }) => {
    const { user, logout } = useAuth();
    const navigate = useNavigate();

    const handleLogout = async () => {
        const result = await confirmAction(
            'Logout',
            'Are you sure you want to end your current session?',
            'Logout'
        );

        if (result.isConfirmed) {
            logout();
            navigate('/login');
        }
    };

    const getRoleName = (roleId) => {
        const roles = {
            1: 'SYSTEM ADMINISTRATOR',
            2: 'ACADEMIC ADMIN',
            3: 'FACULTY MEMBER',
            4: 'STUDENT PORTAL',
            5: 'SUPPORT STAFF'
        };
        return roles[roleId] || 'STANDARD USER';
    };

    return (
        <nav className="navbar px-3 px-lg-4">
            <div className="d-flex align-items-center gap-2 gap-lg-3">
                <button className="btn btn-light bg-white border shadow-sm p-2 d-flex align-items-center justify-content-center" onClick={toggleSidebar} style={{ width: '40px', height: '40px' }}>
                    <FontAwesomeIcon icon={faBars} className="text-primary" />
                </button>

                <div className="d-none d-md-flex align-items-center bg-light rounded-pill px-3 py-1 border" style={{ minWidth: '300px' }}>
                    <FontAwesomeIcon icon={faSearch} className="text-muted me-2 small" />
                    <input
                        type="text"
                        className="bg-transparent border-0 w-100 shadow-none text-sm py-1"
                        placeholder="Search student records or files..."
                        style={{ outline: 'none' }}
                    />
                </div>
            </div>

            <div className="d-flex align-items-center gap-2 gap-md-4">
                <button className="btn btn-link text-secondary p-1 position-relative d-none d-sm-block">
                    <FontAwesomeIcon icon={faBell} />
                    <span className="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-light rounded-circle" style={{ marginTop: '5px' }}></span>
                </button>

                <div className="dropdown">
                    <div
                        className="d-flex align-items-center gap-2 cursor-pointer p-1"
                        role="button"
                        id="userNavDropdown"
                        data-bs-toggle="dropdown"
                        aria-expanded="false"
                    >
                        <div className="text-end d-none d-lg-block me-1">
                            <span className="d-block fw-bold text-dark text-sm mb-0">{(user?.username || 'Guest').toUpperCase()}</span>
                            <span className="text-muted text-xs font-semibold tracking-wider">
                                {getRoleName(user?.role_id)}
                            </span>
                        </div>
                        <div className="bg-primary bg-opacity-10 rounded-circle d-flex align-items-center justify-content-center border" style={{ width: '40px', height: '40px' }}>
                            <FontAwesomeIcon icon={faUserTie} className="text-primary" />
                        </div>
                    </div>

                    <ul className="dropdown-menu dropdown-menu-end border shadow-lg mt-2 py-2" aria-labelledby="userNavDropdown" style={{ minWidth: '200px' }}>
                        <li className="px-3 py-2 text-xs fw-bold text-muted text-uppercase tracking-wider border-bottom mb-2">My Account</li>
                        <li><Link className="dropdown-item py-2 text-sm font-semibold" to="/profile"><FontAwesomeIcon icon={faUserCircle} className="me-2 text-muted" /> PROFILE SETTINGS</Link></li>
                        <li><hr className="dropdown-divider" /></li>
                        <li>
                            <button className="dropdown-item py-2 text-sm font-semibold text-danger" onClick={handleLogout}>
                                <FontAwesomeIcon icon={faSignOutAlt} className="me-2" /> LOGOUT SESSION
                            </button>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    );
};

export default Navbar;
