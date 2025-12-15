const express = require('express');
const router = express.Router();
const db = require('../config/db');

// ==============================
// GET Semua Company (yang belum dihapus)
// ==============================
router.get('/', (req, res) => {
  const sql = `
    SELECT * FROM companies 
    WHERE deleted_at IS NULL
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

// ==============================
// GET Satu Company by ID
// ==============================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT * FROM companies 
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    if (results.length === 0) return res.status(404).json({ message: 'Company not found' });
    res.json(results[0]);
  });
});

// ==============================
// CREATE Company
// ==============================
router.post('/', (req, res) => {
  const { name, address, phone, is_active, created_by } = req.body;

  const sql = `
    INSERT INTO companies (name, address, phone, is_active, created_by, created_at)
    VALUES (?, ?, ?, ?, ?, NOW())
  `;
  db.query(sql, [name, address, phone, is_active, created_by], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    res.status(201).json({ message: 'Company created', company_id: result.insertId });
  });
});

// ==============================
// UPDATE Company
// ==============================
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { name, address, phone, is_active, updated_by } = req.body;

  const sql = `
    UPDATE companies 
    SET name = ?, address = ?, phone = ?, is_active = ?, 
        updated_by = ?, updated_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [name, address, phone, is_active, updated_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    if (result.affectedRows === 0) return res.status(404).json({ message: 'Company not found' });
    res.json({ message: 'Company updated' });
  });
});

// ==============================
// SOFT DELETE Company
// ==============================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = req.body?.deleted_by || null;

  const sql = `
    UPDATE companies 
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err.message });
    if (result.affectedRows === 0) return res.status(404).json({ message: 'Company not found or already deleted' });
    res.json({ message: 'Company deleted (soft delete)' });
  });
});

module.exports = router;
