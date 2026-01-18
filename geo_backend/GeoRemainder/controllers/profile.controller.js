const pool = require('../config/db');

exports.getProfile = async (req, res) => {
  try {
    const userId = req.user.id; // decoded from JWT in authMiddleware
    const result = await pool.query(
      'SELECT username, email FROM users WHERE id = $1',
      [userId]
    );

    if (!result.rows.length) {
      return res.status(404).json({ message: 'User not found' });
    }

    const user = result.rows[0];

    // Optional: generate a random avatar URL (like in Flutter)
    const profileUrl = `https://api.dicebear.com/7.x/adventurer/png?seed=${user.username}`;

    res.json({
      username: user.username,
      email: user.email,
      profileUrl,
    });
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: 'Server error' });
  }
};
