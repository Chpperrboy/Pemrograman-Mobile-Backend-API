// routes/users.js
const express = require('express');
const router = express.Router();
const db = require('../config/db');
const bcrypt = require('bcryptjs');

const SALT_ROUNDS = 10;

// ==============================
// GET Semua User (yang belum dihapus)
// ==============================
router.get('/', (req, res) => {
  const sql = `SELECT * FROM users WHERE deleted_at IS NULL`;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

// ==============================
// GET Satu User by ID
// ==============================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `SELECT * FROM users WHERE id = ? AND deleted_at IS NULL`;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    if (results.length === 0) return res.status(404).json({ message: 'User not found' });
    res.json(results[0]);
  });
});

// ==============================
// CREATE User (REGISTER)
// ==============================
router.post('/', (req, res) => {
  console.log('HEADERS:', req.headers);
  console.log('BODY:', req.body);

  const {
    username,
    password,
    email,
    company_id,
    factory_id,
    is_active = 1,
    created_by = null
  } = req.body || {};

  // 🔴 VALIDASI WAJIB
  if (!username || !password) {
    return res.status(400).json({
      message: 'username dan password wajib diisi'
    });
  }

  // 🔴 VALIDASI EMAIL (OPTIONAL TAPI AMAN)
  if (email && !email.includes('@')) {
    return res.status(400).json({
      message: 'Format email tidak valid'
    });
  }

  // 🔴 HASH PASSWORD
  bcrypt.hash(password, SALT_ROUNDS, (hashErr, hashedPassword) => {
    if (hashErr) {
      console.error('Bcrypt error:', hashErr);
      return res.status(500).json({
        message: 'Gagal memproses password'
      });
    }

    const sql = `
      INSERT INTO users 
      (username, password, email, company_id, factory_id, is_active, created_by, created_at)
      VALUES (?, ?, ?, ?, ?, ?, ?, NOW())
    `;

    const params = [
      username,
      hashedPassword,
      email || null,
      company_id || null,
      factory_id || null,
      is_active,
      created_by
    ];

    db.query(sql, params, (err, result) => {
      if (err) {
        console.error('DB insert error:', err);

        // 🔴 HANDLE DUPLICATE USERNAME / EMAIL
        if (err.code === 'ER_DUP_ENTRY') {
          return res.status(409).json({
            message: 'Username atau email sudah terdaftar'
          });
        }

        return res.status(500).json({
          message: 'Gagal menyimpan user',
          error: err.message
        });
      }

      return res.status(201).json({
        message: 'User berhasil dibuat',
        user_id: result.insertId
      });
    });
  });
});

// ==============================
// LOGIN User
// ==============================
router.post('/login', (req, res) => {
  const body = req.body || {};
  const { username, password } = body;

  if (!username || !password) {
    return res.status(400).json({ message: 'username dan password wajib diisi' });
  }

  const sql = `
    SELECT id, username, password, is_active
    FROM users
    WHERE username = ? AND deleted_at IS NULL
    LIMIT 1
  `;

  db.query(sql, [username], (err, results) => {
    if (err) {
      console.error('DB error (login):', err);
      return res.status(500).json({ message: 'Server error' });
    }

    if (results.length === 0) {
      return res.status(401).json({ message: 'User not found' });
    }

    const user = results[0];

    // Optional: check is_active if your app uses Y/N or 1/0
    // If using enum('Y','N') in DB you may need:
    // if (user.is_active && user.is_active !== 'Y') return res.status(403).json({ message: 'User inactive' });

    bcrypt.compare(password, user.password, (cmpErr, match) => {
      if (cmpErr) {
        console.error('Bcrypt compare error:', cmpErr);
        return res.status(500).json({ message: 'Server error' });
      }

      if (!match) {
        return res.status(401).json({ message: 'Password salah' });
      }

      // Jika mau, buat token JWT di sini. Untuk sekarang cukup kembalikan info user minimal.
      return res.json({
        message: 'Login berhasil',
        user: {
          id: user.id,
          username: user.username
        }
      });
    });
  });
});

// ==============================
// UPDATE User
// ==============================
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const body = req.body || {};

  const {
    username,
    password,
    email = null,
    company_id = null,
    factory_id = null,
    is_active = 1,
    updated_by = null
  } = body;

  const performUpdate = (passwordToSave) => {
    const sql = `
      UPDATE users 
      SET username = ?, password = ?, email = ?, company_id = ?, factory_id = ?, 
          is_active = ?, updated_by = ?, updated_at = NOW()
      WHERE id = ? AND deleted_at IS NULL
    `;
    const params = [username, passwordToSave, email, company_id, factory_id, is_active, updated_by, id];

    db.query(sql, params, (err, result) => {
      if (err) {
        console.error('DB update error:', err);
        return res.status(500).json({ error: err.message });
      }
      if (result.affectedRows === 0) return res.status(404).json({ message: 'User not found' });
      res.json({ message: 'User updated' });
    });
  };

  if (password) {
    bcrypt.hash(password, SALT_ROUNDS, (hashErr, hashedPassword) => {
      if (hashErr) {
        console.error('Bcrypt error:', hashErr);
        return res.status(500).json({ error: 'Error processing password' });
      }
      performUpdate(hashedPassword);
    });
  } else {
    db.query('SELECT password FROM users WHERE id = ? AND deleted_at IS NULL', [id], (err, results) => {
      if (err) return res.status(500).json({ error: err.message });
      if (results.length === 0) return res.status(404).json({ message: 'User not found' });
      const existingPassword = results[0].password;
      performUpdate(existingPassword);
    });
  }
});

// ==============================
// SOFT DELETE User
// ==============================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = (req.body && req.body.deleted_by) ? req.body.deleted_by : null;

  const sql = `
    UPDATE users 
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    if (result.affectedRows === 0) return res.status(404).json({ message: 'User not found or already deleted' });
    res.json({ message: 'User deleted (soft delete)' });
  });
});



module.exports = router;
