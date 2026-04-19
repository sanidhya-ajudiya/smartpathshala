import React from 'react';

const Card = ({ children, title, subtitle, extra, className = '', bodyClassName = '', headerClassName = '' }) => {
    return (
        <div className={`card ${className}`}>
            {(title || subtitle || extra) && (
                <div className={`card-header d-flex align-items-center justify-content-between ${headerClassName}`}>
                    <div>
                        {title && <h5 className="mb-0 font-semibold">{title}</h5>}
                        {subtitle && <p className="text-muted text-xs mb-0 mt-1">{subtitle}</p>}
                    </div>
                    {extra && <div className="card-extra">{extra}</div>}
                </div>
            )}
            <div className={`card-body ${bodyClassName}`}>
                {children}
            </div>
        </div>
    );
};

export default Card;
