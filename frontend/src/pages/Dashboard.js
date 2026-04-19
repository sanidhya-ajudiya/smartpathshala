import React, { useEffect, useState } from 'react';
import { useAuth } from '../context/AuthContext';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import {
    faUsers, faChalkboardTeacher, faMoneyBillWave, faBook, faSchool,
    faCalendarAlt, faUserGraduate, faPercentage, faClock, faClipboardList
} from '@fortawesome/free-solid-svg-icons';
import PageHeader from '../components/UI/PageHeader';
import Badge from '../components/UI/Badge';
import dashboardService from '../services/dashboardService';

const StatisticCard = ({ title, count, icon, color, trend, trendValue, subtitle }) => (
    <div className="col-12 col-sm-6 col-xl-3">
        <div className="card h-100 shadow-classic border-0">
            <div className="card-body p-4">
                <div className="d-flex align-items-center justify-content-between mb-3">
                    <div className={`rounded-3 d-flex align-items-center justify-content-center bg-${color} bg-opacity-10 text-${color}`} style={{ width: '48px', height: '48px' }}>
                        <FontAwesomeIcon icon={icon} size="lg" />
                    </div>
                </div>
                <h6 className="text-muted text-xs font-semibold tracking-wider text-uppercase mb-2">{title}</h6>
                <div className="d-flex align-items-baseline gap-2">
                    <h3 className="mb-0 fw-bold">{count}</h3>
                    {subtitle && <span className="text-xs text-muted">{subtitle}</span>}
                </div>
            </div>
        </div>
    </div>
);

const Dashboard = () => {
    const { user, loading: authLoading, hasPermission } = useAuth();
    const [stats, setStats] = useState({});
    const [loading, setLoading] = useState(true);
    const [currentDate, setCurrentDate] = useState('');

    useEffect(() => {
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
        setCurrentDate(new Date().toLocaleDateString('en-US', options));

        if (user) {
            fetchStats();
        }
    }, [user]);

    const fetchStats = async () => {
        try {
            setLoading(true);
            // Check if Super Admin or Admin to fetch full school stats
            if (user.role_id === 1 || user.role_id === 2) {
                const response = await dashboardService.getStats();
                if (response.success) {
                    const data = response.data;
                    setStats({
                        param1: { title: 'TOTAL STUDENTS', count: data.totalStudents, icon: faUsers, color: 'primary' },
                        param2: { title: 'TOTAL TEACHERS', count: data.totalTeachers, icon: faChalkboardTeacher, color: 'info' },
                        param3: { title: 'COLLECTED FEES', count: `₹${parseFloat(data.feesCollected).toLocaleString()}`, icon: faMoneyBillWave, color: 'success' },
                        param4: { title: 'CAMPUS CLASSES', count: data.totalClasses, icon: faSchool, color: 'warning' }
                    });
                }
            } else if (user.role_id === 3) {
                // Teacher Mock (would need its own dynamic endpoint eventually)
                setStats({
                    param1: { title: 'MY STUDENTS', count: 45, icon: faUsers, color: 'primary' },
                    param2: { title: 'CLASSES TODAY', count: 4, icon: faClipboardList, color: 'info' },
                    param3: { title: 'PENDING REVIEWS', count: 12, icon: faBook, color: 'warning' },
                    param4: { title: 'LEAVE STATUS', count: 'Active', icon: faClock, color: 'success' }
                });
            } else {
                // Student Mock
                setStats({
                    param1: { title: 'ATTENDANCE', count: '92%', icon: faUserGraduate, color: 'primary' },
                    param2: { title: 'NEXT EXAM', count: 'Maths', icon: faBook, color: 'danger', subtitle: 'In 3 Days' },
                    param3: { title: 'FEES STATUS', count: 'PAID', icon: faMoneyBillWave, color: 'success' },
                    param4: { title: 'AVG GRADE', count: 'A+', icon: faPercentage, color: 'info' }
                });
            }
        } catch (error) {
            console.error('Error fetching dashboard stats:', error);
        } finally {
            setLoading(false);
        }
    };

    if (authLoading || loading) return (
        <div className="d-flex justify-content-center align-items-center vh-100">
            <div className="spinner-border text-primary" role="status">
                <span className="visually-hidden">Loading...</span>
            </div>
        </div>
    );

    return (
        <div className="container-fluid animate-fade-in">
            <PageHeader
                title={`WELCOME BACK, ${user ? (user.first_name || user.username).toUpperCase() : 'USER'}`}
                subtitle="Overview of school activities and academic performance metrics."
                action={
                    <div className="d-flex gap-3 align-items-center">
                        <div className="bg-white px-4 py-2 rounded-pill shadow-sm border border-light d-flex align-items-center d-none d-md-flex">
                            <FontAwesomeIcon icon={faCalendarAlt} className="text-primary me-3" />
                            <span className="fw-semibold text-primary">{currentDate}</span>
                        </div>
                        {user && (
                            <Badge variant="primary" className="px-3 py-2 border-0">
                                {user.role_id === 1 ? 'SUPER ADMIN' :
                                    user.role_id === 2 ? 'ADMINISTRATOR' :
                                        user.role_id === 3 ? 'FACULTY' :
                                            user.role_id === 4 ? 'STUDENT' : 'STAFF'}
                            </Badge>
                        )}
                    </div>
                }
            />

            {/* Statistics Row */}
            <div className="row g-4 mb-5">
                {stats.param1 && <StatisticCard {...stats.param1} />}
                {stats.param2 && <StatisticCard {...stats.param2} />}
                {stats.param3 && <StatisticCard {...stats.param3} />}
                {stats.param4 && <StatisticCard {...stats.param4} />}
            </div>

        </div>
    );
};

export default Dashboard;
