const express = require('express');
const router = express.Router();
const db = require('../config/db');

// =====================
// GET semua kategori aset (hanya yang belum dihapus)
// =====================
router.get('/', (req, res) => {
  const sql = `
    SELECT * FROM asset_categories 
    WHERE deleted_at IS NULL
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
});

// =====================
// GET satu kategori aset berdasarkan ID
// =====================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT * FROM asset_categories 
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err });
    if (results.length === 0)
      return res.status(404).json({ message: 'Kategori aset tidak ditemukan' });
    res.json(results[0]);
  });
});

// =====================
// POST - Tambah kategori aset baru
// =====================
router.post('/', (req, res) => {
  const { code, name, is_active, created_by } = req.body;

  if (!code || !name)
    return res.status(400).json({ message: 'Field wajib diisi: code dan name' });

  const sql = `
    INSERT INTO asset_categories 
    (code, name, is_active, created_by, created_at)
    VALUES (?, ?, ?, ?, NOW())
  `;
  db.query(sql, [code, name, is_active ?? 1, created_by], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({ message: 'Kategori aset berhasil ditambahkan', id: result.insertId });
  });
});

// =====================
// PUT - Update kategori aset
// =====================
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { code, name, is_active, updated_by } = req.body;

  const sql = `
    UPDATE asset_categories 
    SET code = ?, name = ?, is_active = ?, updated_by = ?, updated_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [code, name, is_active, updated_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Kategori aset tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Kategori aset berhasil diperbarui' });
  });
});

// =====================
// DELETE (Soft Delete) kategori aset
// =====================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = req.body?.deleted_by || null;

  const sql = `
    UPDATE asset_categories 
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Kategori aset tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Kategori aset berhasil dihapus (soft delete)' });
  });
});

module.exports = router;
