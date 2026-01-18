const express = require('express');
const router = express.Router();
const authMiddleware = require('../middleware/auth.Middleware');
const profileController = require('../controllers/profile.controller');

// Protected route
router.get('/', authMiddleware, profileController.getProfile);

module.exports = router;
