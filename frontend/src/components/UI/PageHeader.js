import React from 'react';
import { Link } from 'react-router-dom';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { faChevronRight, faHome } from '@fortawesome/free-solid-svg-icons';

const PageHeader = ({ title, subtitle, breadcrumbs = [], action }) => {
    return (
        <div className="d-md-flex align-items-center justify-content-between mb-4 mt-2">
            <div>
                {/* Breadcrumbs */}
                {breadcrumbs.length > 0 && (
                    <nav aria-label="breadcrumb" className="mb-2">
                        <ol className="breadcrumb mb-0" style={{ fontSize: '0.75rem' }}>
                            <li className="breadcrumb-item">
                                <Link to="/" className="text-muted text-decoration-none font-semibold">
                                    <FontAwesomeIcon icon={faHome} className="me-1" />
                                    DASHBOARD
                                </Link>
                            </li>
                            {breadcrumbs.map((crumb, idx) => (
                                <li
                                    key={idx}
                                    className={`breadcrumb-item d-flex align-items-center ${idx === breadcrumbs.length - 1 ? 'active' : ''}`}
                                >
                                    <FontAwesomeIcon icon={faChevronRight} className="mx-2 text-muted" style={{ fontSize: '0.5rem' }} />
                                    <span className={idx === breadcrumbs.length - 1 ? 'text-primary font-semibold' : 'text-muted'}>
                                        {crumb.text.toUpperCase()}
                                    </span>
                                </li>
                            ))}
                        </ol>
                    </nav>
                )}

                <h3 className="mb-1 font-semibold text-primary">{title.toUpperCase()}</h3>
                {subtitle && <p className="text-muted text-sm mb-0">{subtitle}</p>}
            </div>

            {action && (
                <div className="mt-4 mt-md-0 d-flex gap-2">
                    {action}
                </div>
            )}
        </div>
    );
};

export default PageHeader;
