const { Pool } = require('pg');
const pool = new Pool({
  user: 'postgres',
  host: 'localhost',
  database: 'auth_db',
  password: 'Jesu1981@',
  port: 5432,
});
module.exports = pool;
