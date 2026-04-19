const express = require('express');
const router = express.Router();
const classController = require('../controllers/classController');
const { authMiddleware, permissionMiddleware } = require('../middleware/auth');
const { check } = require('express-validator');
const validate = require('../middleware/validationMiddleware');

router.get('/', authMiddleware, classController.getAllClasses);
router.get('/:id', authMiddleware, classController.getClassById);

router.post('/',
    authMiddleware,
    [
        check('name', 'Class name is required').not().isEmpty(),
        check('level', 'Class level is required').not().isEmpty(),
    ],
    validate,
    classController.createClass
);

router.put('/:id',
    authMiddleware,
    [
        check('name', 'Class name is required').not().isEmpty(),
        check('level', 'Class level is required').not().isEmpty(),
    ],
    validate,
    classController.updateClass
);

router.delete('/:id', authMiddleware, classController.deleteClass);

module.exports = router;
