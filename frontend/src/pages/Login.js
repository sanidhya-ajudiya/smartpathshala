import React, { useState, useEffect } from 'react';
import { useNavigate } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { FontAwesomeIcon } from '@fortawesome/react-fontawesome';
import { 
    faUser, faLock, faGraduationCap, faShieldAlt, 
    faEye, faEyeSlash 
} from '@fortawesome/free-solid-svg-icons';
import Button from '../components/UI/Button';
import Input from '../components/UI/Input';

const Login = () => {
    const [username, setUsername] = useState('');
    const [password, setPassword] = useState('');
    const [showPassword, setShowPassword] = useState(false);
    const [rememberMe, setRememberMe] = useState(false);
    const [error, setError] = useState('');
    const [loading, setLoading] = useState(false);
    const { login } = useAuth();
    const navigate = useNavigate();

    useEffect(() => {
        const savedUser = localStorage.getItem('remembered_username');
        if (savedUser) {
            setUsername(savedUser);
            setRememberMe(true);
        }
    }, []);

    const handleSubmit = async (e) => {
        e.preventDefault();
        setError('');
        setLoading(true);

        try {
            const result = await login(username, password);
            if (result.success) {
                if (rememberMe) {
                    localStorage.setItem('remembered_username', username);
                } else {
                    localStorage.removeItem('remembered_username');
                }
                navigate('/dashboard');
            } else {
                setError(result.message || 'Invalid credentials. Please verify your username and password.');
            }
        } catch (err) {
            setError('System synchronization failed. Please check your network connection.');
        } finally {
            setLoading(false);
        }
    };

    return (
        <div className="auth-wrapper" style={{ background: '#f0f2f5' }}>
            <div className="auth-card card shadow-lg p-0 border-0" style={{ maxWidth: '420px', borderRadius: '12px', overflow: 'hidden' }}>
                <div className="bg-primary p-4 text-center text-white">
                    <FontAwesomeIcon icon={faGraduationCap} size="3x" className="mb-3 opacity-75" />
                    <h4 className="font-semibold tracking-wider mb-1">SMART PATHSHALA</h4>
                    <p className="text-xs text-white text-opacity-75 mb-0 font-semibold tracking-wider">SECURE ADMINISTRATIVE PORTAL</p>
                </div>
                
                <div className="card-body p-4 p-md-5">
                    {error && (
                        <div className="alert alert-danger border-0 shadow-sm py-2 text-xs font-semibold mb-4 d-flex align-items-center">
                            <FontAwesomeIcon icon={faShieldAlt} className="me-2 text-sm" />
                            {error.toUpperCase()}
                        </div>
                    )}

                    <form onSubmit={handleSubmit}>
                        <div className="mb-4">
                            <Input
                                label="OFFICIAL USERNAME"
                                name="username"
                                value={username}
                                onChange={(e) => setUsername(e.target.value)}
                                placeholder="Enter your username"
                                required
                                icon={<FontAwesomeIcon icon={faUser} className="text-muted" />}
                            />
                        </div>

                        <div className="mb-3 position-relative">
                            <Input
                                label="SECURITY PASSWORD"
                                type={showPassword ? 'text' : 'password'}
                                name="password"
                                value={password}
                                onChange={(e) => setPassword(e.target.value)}
                                placeholder="Enter your password"
                                required
                                icon={<FontAwesomeIcon icon={faLock} className="text-muted" />}
                            />
                            <button 
                                type="button"
                                className="btn btn-link position-absolute end-0 top-50 translate-middle-y mt-2 me-2 text-muted shadow-none border-0"
                                onClick={() => setShowPassword(!showPassword)}
                                style={{ zIndex: 10 }}
                            >
                                <FontAwesomeIcon icon={showPassword ? faEyeSlash : faEye} size="xs" />
                            </button>
                        </div>

                        <div className="d-flex justify-content-between align-items-center mb-4">
                            <div className="form-check">
                                <input 
                                    className="form-check-input shadow-none" 
                                    type="checkbox" 
                                    id="rememberMe" 
                                    checked={rememberMe}
                                    onChange={(e) => setRememberMe(e.target.checked)}
                                />
                                <label className="form-check-label text-xs font-semibold text-muted" htmlFor="rememberMe">
                                    REMEMBER ACCESS
                                </label>
                            </div>
                            <a href="#" className="text-xs font-semibold text-primary text-decoration-none">FORGOT PASSWORD?</a>
                        </div>

                        <Button
                            type="submit"
                            className="w-100 py-2 font-semibold tracking-wider"
                            loading={loading}
                        >
                            SECURE LOGIN
                        </Button>
                    </form>
                </div>
                
                <div className="bg-light p-3 text-center border-top">
                    <p className="text-xs text-muted mb-0 font-semibold opacity-75">© 2024 INSTITUTION MANAGEMENT SYSTEM</p>
                </div>
            </div>
        </div>
    );
};

export default Login;
