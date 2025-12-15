const express = require('express');
const router = express.Router();
const db = require('../config/db');

// =====================
// GET semua lokasi (hanya yang belum dihapus)
// =====================
router.get('/', (req, res) => {
  const sql = `
    SELECT * FROM locations 
    WHERE deleted_at IS NULL
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
});

// =====================
// GET satu lokasi berdasarkan ID
// =====================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT * FROM locations 
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err });
    if (results.length === 0)
      return res.status(404).json({ message: 'Lokasi tidak ditemukan' });
    res.json(results[0]);
  });
});

// =====================
// POST - Tambah lokasi baru
// =====================
router.post('/', (req, res) => {
  const { departement_id, code, name, is_active, created_by } = req.body;

  if (!departement_id || !code || !name)
    return res.status(400).json({ message: 'Field wajib diisi: departement_id, code, name' });

  const sql = `
    INSERT INTO locations 
    (departement_id, code, name, is_active, created_by, created_at)
    VALUES (?, ?, ?, ?, ?, NOW())
  `;
  db.query(sql, [departement_id, code, name, is_active ?? 1, created_by], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({ message: 'Lokasi berhasil ditambahkan', id: result.insertId });
  });
});

// =====================
// PUT - Update lokasi
// =====================
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { departement_id, code, name, is_active, updated_by } = req.body;

  const sql = `
    UPDATE locations 
    SET departement_id = ?, code = ?, name = ?, is_active = ?, updated_by = ?, updated_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [departement_id, code, name, is_active, updated_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Lokasi tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Lokasi berhasil diperbarui' });
  });
});

// =====================
// DELETE (Soft Delete) lokasi
// =====================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = req.body?.deleted_by || null;

  const sql = `
    UPDATE locations 
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Lokasi tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Lokasi berhasil dihapus (soft delete)' });
  });
});

module.exports = router;
