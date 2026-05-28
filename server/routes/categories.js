'use strict';

const express = require('express');
const { pool } = require('../db');

const router = express.Router();

router.get('/', async (_req, res, next) => {
  try {
    const [rows] = await pool.query(
      `SELECT slug, name, display_order
         FROM categories
        ORDER BY display_order ASC, name ASC`
    );
    res.json({ data: rows });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
