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

async function fixPasswords() {
    const connection = await mysql.createConnection(config);
    try {
        console.log('Fixing user passwords in database...');

        const [users] = await connection.query('SELECT id, username, password_hash FROM users');
        const salt = await bcrypt.genSalt(10);

        for (const user of users) {
            // Check if it's already a bcrypt hash (starts with $2a$ or $2b$)
            if (!user.password_hash.startsWith('$2a$') && !user.password_hash.startsWith('$2b$')) {
                console.log(`Hashing password for user: ${user.username}`);
                const hashed = await bcrypt.hash(user.password_hash, salt);
                await connection.query('UPDATE users SET password_hash = ? WHERE id = ?', [hashed, user.id]);
            }
        }

        console.log('All passwords have been properly hashed.');
    } catch (error) {
        console.error('Error fixing passwords:', error);
    } finally {
        await connection.end();
        process.exit();
    }
}

fixPasswords();
