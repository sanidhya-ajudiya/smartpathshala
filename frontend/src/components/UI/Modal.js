import React from 'react';
import { Modal as RbModal } from 'react-bootstrap';

const Modal = ({ show, onHide, title, children, footer, size = 'md', centered = true }) => {
    return (
        <RbModal show={show} onHide={onHide} centered={centered} size={size} contentClassName="shadow-lg">
            <RbModal.Header closeButton className="border-bottom py-3 px-4 bg-light">
                <RbModal.Title className="font-semibold text-primary h6 mb-0">
                    {title.toUpperCase()}
                </RbModal.Title>
            </RbModal.Header>
            <RbModal.Body className="p-4">
                {children}
            </RbModal.Body>
            {footer && (
                <RbModal.Footer className="border-top py-3 px-4">
                    {footer}
                </RbModal.Footer>
            )}
        </RbModal>
    );
};

export default Modal;
