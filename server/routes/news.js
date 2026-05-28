'use strict';

const express = require('express');
const { pool } = require('../db');

const router = express.Router();

router.get('/', async (req, res, next) => {
  try {
    const limit = Math.min(Number(req.query.limit) || 12, 50);
    const [rows] = await pool.query(
      `SELECT id, title, category, excerpt, content, thumbnail,
              DATE_FORMAT(published_at, '%d/%m/%Y') AS date,
              published_at
         FROM news
        ORDER BY published_at DESC
        LIMIT ?`,
      [limit]
    );
    res.json({ data: rows });
  } catch (err) {
    next(err);
  }
});

router.get('/:id', async (req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT id, title, category, excerpt, content, thumbnail,
              DATE_FORMAT(published_at, '%d/%m/%Y') AS date
         FROM news
        WHERE id = ?
        LIMIT 1`,
      [req.params.id]
    );
    if (!rows.length) return res.status(404).json({ error: 'Không tìm thấy bài viết.' });
    res.json({ data: rows[0] });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
