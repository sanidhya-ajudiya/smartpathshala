import axios from 'axios';

const API_URL = 'http://localhost:5000/api/departments';

const getAuthHeader = () => {
    const token = localStorage.getItem('token');
    return { headers: { Authorization: `Bearer ${token}` } };
};

const departmentService = {
    getAllDepartments: async () => {
        const response = await axios.get(API_URL, getAuthHeader());
        return response.data;
    }
};

export default departmentService;
