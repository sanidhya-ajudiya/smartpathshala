const express = require('express');
const router = express.Router();
const departmentController = require('../controllers/departmentController');
const { authMiddleware } = require('../middleware/auth');

router.get('/', authMiddleware, departmentController.getAllDepartments);

module.exports = router;
