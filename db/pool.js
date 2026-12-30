import pg from 'pg';

const { Pool } = pg;

const pool = new Pool({
    connectionString: process.env.DATABASE_URL,
    enableChannelBinding: true,
});

pool.on('error', (err) => {
    console.error('Unexpected database error:', err);
});

export { pool };
