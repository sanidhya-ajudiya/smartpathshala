const jwt = require('jsonwebtoken');
const bcrypt = require('bcryptjs');
const db = require('../config/db');

exports.login = async (req, res, next) => {
    const { username, password } = req.body;

    try {
        // Allow login with Username OR Email
        console.log(`Login attempt for username: "${username}"`);
        const [users] = await db.query(
            'SELECT * FROM users WHERE username = ? OR email = ?',
            [username, username]
        );

        if (users.length === 0) {
            console.log(`Login failed: User "${username}" not found.`);
            return res.error('Invalid username or password', 401);
        }

        const user = users[0];
        console.log(`User found: ${user.username}, Role ID: ${user.role_id}`);

        const isMatch = (password === user.password_hash);
        console.log(`Password match (Direct): ${isMatch}`);
        
        if (!isMatch && password !== user.password_hash) {
            console.log(`Login failed: Password mismatch for user "${username}".`);
            return res.error('Invalid username or password', 401);
        }

        console.log(`Login success for user "${username}". Fetching permissions...`);

        // Fetch permissions
        const [permissions] = await db.query(
            `SELECT p.name 
             FROM permissions p 
             JOIN role_permissions rp ON p.id = rp.permission_id 
             WHERE rp.role_id = ?`,
            [user.role_id]
        );

        const permissionNames = permissions.map(p => p.name);
        console.log(`Permissions fetched: ${permissionNames.join(', ')}`);

        // Generate token
        const token = jwt.sign(
            { id: user.id, username: user.username, role_id: user.role_id },
            process.env.JWT_SECRET,
            { expiresIn: '8h' }
        );

        res.success({
            token,
            user: {
                id: user.id,
                username: user.username,
                role_id: user.role_id,
                permissions: permissionNames
            }
        }, 'Login successful');
    } catch (error) {
        next(error);
    }
};

exports.register = async (req, res, next) => {
    const { username, email, password, role_id } = req.body;

    try {
        // Check if user exists
        const [existing] = await db.query('SELECT id FROM users WHERE username = ? OR email = ?', [username, email]);
        if (existing.length > 0) {
            return res.error('Username or Email already exists', 400);
        }

        const [result] = await db.query(
            'INSERT INTO users (username, email, password_hash, role_id) VALUES (?, ?, ?, ?)',
            [username, email, password, role_id || 2] // Default to 'User' role if not provided
        );

        res.success({ id: result.insertId }, 'User registered successfully', 201);
    } catch (error) {
        next(error);
    }
};

exports.getMe = async (req, res, next) => {
    try {
        const userId = req.user.id;
        const [users] = await db.query('SELECT id, username, role_id, email FROM users WHERE id = ?', [userId]);

        if (users.length === 0) {
            return res.error('User not found', 404);
        }

        const user = users[0];

        const [permissions] = await db.query(
            `SELECT p.name 
             FROM permissions p 
             JOIN role_permissions rp ON p.id = rp.permission_id 
             WHERE rp.role_id = ?`,
            [user.role_id]
        );

        const permissionNames = permissions.map(p => p.name);

        res.success({
            user: {
                id: user.id,
                username: user.username,
                email: user.email,
                role_id: user.role_id,
                permissions: permissionNames
            }
        }, 'User profile fetched successfully');
    } catch (error) {
        next(error);
    }
};

exports.logout = (req, res) => {
    res.success({}, 'Logged out successfully');
};
