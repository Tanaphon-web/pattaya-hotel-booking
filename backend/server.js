const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const bodyParser = require('body-parser');
require('dotenv').config();

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Database connection pool
let pool;

async function initializeDatabase() {
  try {
    pool = mysql.createPool({
      host: process.env.DB_HOST || 'database',
      user: process.env.DB_USER || 'root',
      password: process.env.DB_PASSWORD || 'rootpassword',
      database: process.env.DB_NAME || 'hotel_booking',
      waitForConnections: true,
      connectionLimit: 10,
      queueLimit: 0
    });

    // Test connection
    const connection = await pool.getConnection();
    console.log('✅ Database connected successfully');
    connection.release();
  } catch (error) {
    console.error('❌ Database connection error:', error);
    // Retry after 5 seconds
    setTimeout(initializeDatabase, 5000);
  }
}

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ 
    status: 'healthy', 
    timestamp: new Date().toISOString(),
    service: 'Pattaya Hotel Booking API'
  });
});

// GET all hotels
app.get('/api/hotels', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM hotels ORDER BY name');
    res.json({ success: true, data: rows });
  } catch (error) {
    console.error('Error fetching hotels:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// GET hotel by ID
app.get('/api/hotels/:id', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT * FROM hotels WHERE id = ?', [req.params.id]);
    if (rows.length === 0) {
      return res.status(404).json({ success: false, error: 'Hotel not found' });
    }
    res.json({ success: true, data: rows[0] });
  } catch (error) {
    console.error('Error fetching hotel:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// GET all bookings
app.get('/api/bookings', async (req, res) => {
  try {
    const [rows] = await pool.query(`
      SELECT b.*, h.name as hotel_name, h.type 
      FROM bookings b 
      JOIN hotels h ON b.hotel_id = h.id 
      ORDER BY b.created_at DESC
    `);
    res.json({ success: true, data: rows });
  } catch (error) {
    console.error('Error fetching bookings:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// POST create booking
app.post('/api/bookings', async (req, res) => {
  try {
    const { hotel_id, customer_name, customer_email, customer_phone, check_in, check_out, guests, total_price } = req.body;
    
    // Validate required fields
    if (!hotel_id || !customer_name || !customer_email || !check_in || !check_out || !guests) {
      return res.status(400).json({ 
        success: false, 
        error: 'Missing required fields' 
      });
    }

    const [result] = await pool.query(
      `INSERT INTO bookings (hotel_id, customer_name, customer_email, customer_phone, check_in, check_out, guests, total_price, status) 
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'confirmed')`,
      [hotel_id, customer_name, customer_email, customer_phone, check_in, check_out, guests, total_price]
    );

    res.status(201).json({ 
      success: true, 
      data: { 
        id: result.insertId,
        message: 'Booking created successfully' 
      } 
    });
  } catch (error) {
    console.error('Error creating booking:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// GET booking by ID
app.get('/api/bookings/:id', async (req, res) => {
  try {
    const [rows] = await pool.query(`
      SELECT b.*, h.name as hotel_name, h.type, h.location 
      FROM bookings b 
      JOIN hotels h ON b.hotel_id = h.id 
      WHERE b.id = ?
    `, [req.params.id]);
    
    if (rows.length === 0) {
      return res.status(404).json({ success: false, error: 'Booking not found' });
    }
    res.json({ success: true, data: rows[0] });
  } catch (error) {
    console.error('Error fetching booking:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// DELETE booking
app.delete('/api/bookings/:id', async (req, res) => {
  try {
    const [result] = await pool.query('DELETE FROM bookings WHERE id = ?', [req.params.id]);
    
    if (result.affectedRows === 0) {
      return res.status(404).json({ success: false, error: 'Booking not found' });
    }
    
    res.json({ success: true, message: 'Booking deleted successfully' });
  } catch (error) {
    console.error('Error deleting booking:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// GET statistics
app.get('/api/stats', async (req, res) => {
  try {
    const [totalHotels] = await pool.query('SELECT COUNT(*) as count FROM hotels');
    const [totalBookings] = await pool.query('SELECT COUNT(*) as count FROM bookings');
    const [totalRevenue] = await pool.query('SELECT SUM(total_price) as revenue FROM bookings WHERE status = "confirmed"');
    
    res.json({ 
      success: true, 
      data: {
        totalHotels: totalHotels[0].count,
        totalBookings: totalBookings[0].count,
        totalRevenue: totalRevenue[0].revenue || 0
      }
    });
  } catch (error) {
    console.error('Error fetching stats:', error);
    res.status(500).json({ success: false, error: error.message });
  }
});

// 404 handler
app.use((req, res) => {
  res.status(404).json({ success: false, error: 'Route not found' });
});

// Initialize database and start server
initializeDatabase().then(() => {
  app.listen(PORT, '0.0.0.0', () => {
    console.log(`🚀 Server running on port ${PORT}`);
  });
});
