const mysql = require('mysql2/promise');
const bcrypt = require('bcryptjs');
const dotenv = require('dotenv');
const path = require('path');

dotenv.config({ path: path.join(__dirname, '../.env') });

const config = {
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'smartpathshala_db',
};

async function resetAdmin() {
    const connection = await mysql.createConnection(config);
    try {
        console.log('Resetting superadmin password...');
        const password = 'admin123';
        await connection.query('UPDATE users SET password_hash = ? WHERE username = ?', [password, 'superadmin']);
        console.log('Password for superadmin reset to "admin123" (Plain Text).');

        // Verify it immediately
        const [rows] = await connection.query('SELECT password_hash FROM users WHERE username = ?', ['superadmin']);
        const match = (password === rows[0].password_hash);
        console.log('Verification match:', match);

    } catch (error) {
        console.error('Error resetting password:', error);
    } finally {
        await connection.end();
        process.exit();
    }
}

resetAdmin();
