const db = require('../config/db');

exports.getAllDepartments = async (req, res, next) => {
    try {
        const [departments] = await db.query('SELECT * FROM departments ORDER BY name ASC');
        res.success(departments, 'Departments fetched successfully');
    } catch (error) {
        next(error);
    }
};
