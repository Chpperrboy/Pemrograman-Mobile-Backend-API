const express = require('express');
const cors = require('cors');
const app = express();
const db = require('./config/db');

app.use(cors());

// 🔥 WAJIB (INI FIX REGISTER GAGAL)
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Import semua routes
app.use('/api/users', require('./routes/users'));
app.use('/api/companies', require('./routes/companies'));
app.use('/api/factories', require('./routes/factories'));
app.use('/api/departments', require('./routes/departments'));
app.use('/api/locations', require('./routes/locations'));
app.use('/api/asset_categories', require('./routes/asset_categories'));
app.use('/api/assets', require('./routes/assets'));
app.use('/api/asset_activity_log', require('./routes/asset_activity_log'));

// Tes koneksi database
db.query('SELECT 1', (err) => {
  if (err) {
    console.error('Database connection failed:', err);
  } else {
    console.log('Database connected & query test success');
  }
});

// Jalankan server
const PORT = 3000;
app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});

app.get('/', (req, res) => {
  res.send('API Asset Management is Running');
});
