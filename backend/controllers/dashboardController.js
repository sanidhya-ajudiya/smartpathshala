const db = require('../config/db');

exports.getStats = async (req, res) => {
    try {
        // Run queries in parallel for efficiency
        const [
            [studentCount],
            [teacherCount],
            [classCount],
            [feeTotal],
            [recentStudents],
            [upcomingExams]
        ] = await Promise.all([
            db.query('SELECT COUNT(*) as count FROM students'),
            db.query('SELECT COUNT(*) as count FROM teachers'),
            db.query('SELECT COUNT(*) as count FROM classes'),
            db.query('SELECT SUM(amount_paid) as total FROM student_fees'),
            db.query('SELECT first_name, last_name, admission_date, (SELECT name FROM classes WHERE id = class_id) as class_name FROM students ORDER BY admission_date DESC LIMIT 5'),
            db.query('SELECT name, start_date, (SELECT name FROM classes WHERE id = class_id) as class_name FROM exams WHERE start_date >= CURDATE() ORDER BY start_date ASC LIMIT 5')
        ]);

        res.json({
            success: true,
            data: {
                totalStudents: studentCount[0].count || 0,
                totalTeachers: teacherCount[0].count || 0,
                totalClasses: classCount[0].count || 0,
                feesCollected: feeTotal[0].total || 0,
                recentStudents: recentStudents,
                upcomingExams: upcomingExams
            }
        });
    } catch (error) {
        console.error('Dashboard Stats Error:', error);
        res.status(500).json({
            success: false,
            message: 'Failed to fetch dashboard statistics'
        });
    }
};
