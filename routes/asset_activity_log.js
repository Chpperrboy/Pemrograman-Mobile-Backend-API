const express = require('express');
const router = express.Router();
const db = require('../config/db');

// =====================
// GET semua log
// =====================
router.get('/', (req, res) => {
  const sql = `
    SELECT id, asset_id, location_id, \`condition\`, photo,
           created_by, created_at, updated_by, updated_at,
           deleted_by, deleted_at
    FROM asset_activity_log
    WHERE deleted_at IS NULL
  `;

  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
});

// =====================
// GET satu log berdasarkan ID
// =====================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT * FROM asset_activity_log
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err });
    if (results.length === 0)
      return res.status(404).json({ message: 'Log tidak ditemukan' });
    res.json(results[0]);
  });
});

// =====================
// POST - Tambah log baru
// =====================
router.post('/', (req, res) => {
  const { asset_id, location_id, condition, photo, created_by } = req.body;

  // Validasi field wajib satu per satu
  if (!asset_id) return res.status(400).json({ message: 'Field asset_id wajib diisi' });
  if (!location_id) return res.status(400).json({ message: 'Field location_id wajib diisi' });
  if (!condition) return res.status(400).json({ message: 'Field condition wajib diisi' });

  const sql = `
    INSERT INTO asset_activity_log
    (asset_id, location_id, \`condition\`, photo, created_by, created_at)
    VALUES (?, ?, ?, ?, ?, NOW())
  `;
  const values = [asset_id, location_id, condition, photo, created_by];

  db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({
      message: 'Log aktivitas aset berhasil ditambahkan',
      id: result.insertId
    });
  });
});
// =====================
// PUT - Update log
// =====================
router.put('/:id', (req, res) => {
  const { id } = req.params;
  const { asset_id, location_id, condition, photo, updated_by } = req.body;

  const sql = `
    UPDATE asset_activity_log
    SET asset_id = ?, location_id = ?, \`condition\` = ?, photo = ?,
        updated_by = ?, updated_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  const values = [asset_id, location_id, condition, photo, updated_by, id];

  db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Log tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Log aktivitas aset berhasil diperbarui' });
  });
});

// =====================
// DELETE (Soft Delete)
// =====================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = req.body?.deleted_by || null;

  const sql = `
    UPDATE asset_activity_log
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Log tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Log aktivitas aset berhasil dihapus (soft delete)' });
  });
});

module.exports = router;
