const jwt = require('jsonwebtoken');
const JWT_SECRET = process.env.JWT_SECRET || 'secret';
const authMiddleware = (req, res, next) => {
const token = req.headers.authorization?.split(' ')[1];

if (!token) {
    return res.status(401).json({ message: 'Access denied. Token missing' });
}

try {
    const decoded = jwt.verify(token, JWT_SECRET);
    req.user = decoded;   
    next();
} catch (error) {
    return res.status(401).json({ message: 'Invalid token' });
}
};
module.exports = authMiddleware;
