const express = require('express');
const router = express.Router();
const db = require('../config/db');


// =====================
// GET semua aset (belum dihapus)
// =====================
router.get('/', (req, res) => {
  const sql = `
    SELECT * FROM assets
    WHERE deleted_at IS NULL
  `;
  db.query(sql, (err, results) => {
    if (err) return res.status(500).json({ error: err });
    res.json(results);
  });
});

// =====================
// GET satu aset berdasarkan ID
// =====================
router.get('/:id', (req, res) => {
  const { id } = req.params;
  const sql = `
    SELECT * FROM assets
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [id], (err, results) => {
    if (err) return res.status(500).json({ error: err });
    if (results.length === 0)
      return res.status(404).json({ message: 'Aset tidak ditemukan' });
    res.json(results[0]);
  });
});

// =====================
// POST - Tambah aset baru
// =====================
router.post('/', (req, res) => {
  const {
    departement_id,
    asset_category_id,
    code,
    name,
    serial_number,
    brand_name,
    purchase_date,
    price,
    photo,
    current_location_id,
    current_condition,
    is_active,
    created_by
  } = req.body;

  // Validasi minimal field wajib
  if (!code || !name || !asset_category_id)
    return res.status(400).json({ message: 'Field wajib: code, name, asset_category_id' });

  const sql = `
    INSERT INTO assets 
    (departement_id, asset_category_id, code, name, serial_number, brand_name,
     purchase_date, price, photo, current_location_id, current_condition, 
     is_active, created_by, created_at)
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())
  `;
  const values = [
    departement_id,
    asset_category_id,
    code,
    name,
    serial_number,
    brand_name,
    purchase_date,
    price,
    photo,
    current_location_id,
    current_condition,
    is_active ?? 1,
    created_by
  ];

  db.query(sql, values, (err, result) => {
    if (err) return res.status(500).json({ error: err });
    res.status(201).json({ message: 'Aset berhasil ditambahkan', id: result.insertId });
  });
});

// =====================
// PUT - Update aset
// ==============================
router.put('/:id', (req, res) => {
  const { id } = req.params;

  const {
    departement_id,
    asset_category_id,
    code,
    name,
    serial_number,
    brand_name,
    purchase_date,
    price,
    current_location_id,
    current_condition,
    is_active,
    updated_by
  } = req.body;

  const sql = `
    UPDATE assets
    SET 
      departement_id = ?,
      asset_category_id = ?,
      code = ?,
      name = ?,
      serial_number = ?,
      brand_name = ?,
      purchase_date = ?,
      price = ?,
      current_location_id = ?,
      current_condition = ?,
      is_active = ?,
      updated_by = ?,
      updated_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;

  db.query(
    sql,
    [
      departement_id,
      asset_category_id,
      code,
      name,
      serial_number,
      brand_name,
      purchase_date,
      price,
      current_location_id,
      current_condition,
      is_active,
      updated_by,
      id
    ],
    (err, result) => {
      if (err) return res.status(500).json({ error: err.message });

      if (result.affectedRows === 0) {
        return res.status(404).json({ message: 'Asset tidak ditemukan' });
      }

      res.json({ message: 'Asset berhasil diupdate' });
    }
  );
});
// =====================
// DELETE (Soft Delete)
// =====================
router.delete('/:id', (req, res) => {
  const { id } = req.params;
  const deleted_by = req.body?.deleted_by || null;

  const sql = `
    UPDATE assets
    SET deleted_by = ?, deleted_at = NOW()
    WHERE id = ? AND deleted_at IS NULL
  `;
  db.query(sql, [deleted_by, id], (err, result) => {
    if (err) return res.status(500).json({ error: err });
    if (result.affectedRows === 0)
      return res.status(404).json({ message: 'Aset tidak ditemukan atau sudah dihapus' });
    res.json({ message: 'Aset berhasil dihapus (soft delete)' });
  });
});

module.exports = router;