import React from 'react';

const Input = ({
    label,
    type = 'text',
    name,
    value,
    onChange,
    placeholder,
    required = false,
    className = '',
    error = '',
    icon = null,
    rows = null,
    ...props
}) => {
    const InputTag = rows ? 'textarea' : 'input';

    return (
        <div className={`mb-3 ${className}`}>
            {label && <label className="form-label text-sm font-semibold">{label}{required && ' *'}</label>}
            <div className="input-group">
                {icon && (
                    <span className="input-group-text bg-light border-end-0">
                        {icon}
                    </span>
                )}
                <InputTag
                    type={type}
                    name={name}
                    value={value || ''}
                    onChange={onChange}
                    placeholder={placeholder}
                    required={required}
                    rows={rows}
                    className={`form-control ${icon ? 'border-start-0' : ''} ${error ? 'is-invalid' : ''}`}
                    style={rows ? { minHeight: '100px' } : {}}
                    {...props}
                />
            </div>
            {error && <div className="invalid-feedback d-block mt-1 text-xs">{error}</div>}
        </div>
    );
};

export default Input;
