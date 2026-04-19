import axios from 'axios';

const API_URL = 'http://localhost:5000/api/classes';

// Get auth token helper
const getAuthHeader = () => {
    const token = localStorage.getItem('token');
    return { headers: { Authorization: `Bearer ${token}` } };
};

const classService = {
    getAllClasses: async () => {
        const response = await axios.get(API_URL, getAuthHeader());
        return response.data;
    },

    getClassById: async (id) => {
        const response = await axios.get(`${API_URL}/${id}`, getAuthHeader());
        return response.data;
    },

    createClass: async (classData) => {
        const response = await axios.post(API_URL, classData, getAuthHeader());
        return response.data;
    },

    updateClass: async (id, classData) => {
        const response = await axios.put(`${API_URL}/${id}`, classData, getAuthHeader());
        return response.data;
    },

    deleteClass: async (id) => {
        const response = await axios.delete(`${API_URL}/${id}`, getAuthHeader());
        return response.data;
    }
};

export default classService;
