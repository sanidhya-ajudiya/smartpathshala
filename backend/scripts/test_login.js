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

async function testLogin(username, password) {
    const connection = await mysql.createConnection(config);
    try {
        console.log(`Testing login for username: "${username}"`);
        const [users] = await connection.query('SELECT * FROM users WHERE username = ? OR email = ?', [username, username]);
        
        if (users.length === 0) {
            console.log('Error: User not found in database.');
            return;
        }

        const user = users[0];
        console.log('User found in DB:', { id: user.id, username: user.username });
        console.log('Comparing provided password with hash in DB...');
        console.log('Hash in DB:', user.password_hash);
        
        const isMatch = await bcrypt.compare(password, user.password_hash);
        console.log('Result of bcrypt.compare:', isMatch);

        if (!isMatch) {
            console.log('Fallback check: password === user.password_hash?', password === user.password_hash);
        }

        if (isMatch || password === user.password_hash) {
            console.log('SUCCESS: Login would pass.');
        } else {
            console.log('FAILURE: Login would fail.');
        }

    } catch (error) {
        console.error('Error testing login:', error);
    } finally {
        await connection.end();
        process.exit();
    }
}

const args = process.argv.slice(2);
testLogin(args[0] || 'superadmin', args[1] || 'admin123');
