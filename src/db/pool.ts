import { Pool } from 'pg';

// Connection pool — reuses connections instead of opening a new one per request
// max: 20 is safe for a single service; in prod, PgBouncer handles this at scale
const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  max: 20,
  idleTimeoutMillis: 30000,
  connectionTimeoutMillis: 2000,
});

pool.on('error', (err) => {
  console.error('Unexpected DB pool error:', err);
});

export default pool;
