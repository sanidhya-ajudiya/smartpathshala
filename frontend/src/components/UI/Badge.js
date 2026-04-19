import React from 'react';

const Badge = ({ children, variant = 'primary', className = '', soft = true, showDot = true }) => {
    // We already defined badge-soft-* in index.css
    const badgeClass = soft ? `badge-soft-${variant}` : `bg-${variant} text-white`;

    return (
        <span 
            className={`badge ${badgeClass} ${className}`}
            style={{ 
                letterSpacing: '0.03em', 
                border: soft ? '1px solid transparent' : 'none',
                boxShadow: soft ? 'none' : '0 2px 4px rgba(0,0,0,0.1)'
            }}
        >
            {showDot && soft && (
                <span 
                    style={{ 
                        width: '6px', 
                        height: '6px', 
                        borderRadius: '50%', 
                        backgroundColor: 'currentColor',
                        display: 'inline-block'
                    }} 
                />
            )}
            {children?.toString().toUpperCase() || ''}
        </span>
    );
};

export default Badge;
