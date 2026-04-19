const db = require('../config/db');
const { logAction } = require('../utils/auditLogger');

// Get all classes
exports.getAllClasses = async (req, res, next) => {
    try {
        const [classes] = await db.query('SELECT * FROM classes ORDER BY id ASC');
        res.success(classes, 'Classes fetched successfully');
    } catch (error) {
        next(error);
    }
};

// Get single class by ID
exports.getClassById = async (req, res, next) => {
    try {
        const [rows] = await db.query('SELECT * FROM classes WHERE id = ?', [req.params.id]);
        if (rows.length === 0) {
            return res.error('Class not found', 404);
        }
        res.success(rows[0], 'Class fetched successfully');
    } catch (error) {
        next(error);
    }
};

// Create new class
exports.createClass = async (req, res, next) => {
    const { name, level } = req.body;
    try {
        const [result] = await db.query('INSERT INTO classes (name, level) VALUES (?, ?)', [name, level]);
        
        await logAction(
            req.user.id,
            'CREATE',
            'CLASS',
            `Created new class: ${name} (${level})`,
            req.ip
        );

        res.success({ id: result.insertId }, 'Class created successfully', 201);
    } catch (error) {
        next(error);
    }
};

// Update class
exports.updateClass = async (req, res, next) => {
    const { name, level } = req.body;
    try {
        const [result] = await db.query('UPDATE classes SET name = ?, level = ? WHERE id = ?', [name, level, req.params.id]);
        
        if (result.affectedRows === 0) {
            return res.error('Class not found', 404);
        }

        await logAction(
            req.user.id,
            'UPDATE',
            'CLASS',
            `Updated class ID ${req.params.id}: ${name} (${level})`,
            req.ip
        );

        res.success({}, 'Class updated successfully');
    } catch (error) {
        next(error);
    }
};

// Delete class
exports.deleteClass = async (req, res, next) => {
    try {
        const [result] = await db.query('DELETE FROM classes WHERE id = ?', [req.params.id]);
        
        if (result.affectedRows === 0) {
            return res.error('Class not found', 404);
        }

        await logAction(
            req.user.id,
            'DELETE',
            'CLASS',
            `Deleted class with ID ${req.params.id}`,
            req.ip
        );

        res.success({}, 'Class deleted successfully');
    } catch (error) {
        next(error);
    }
};
