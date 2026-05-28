'use strict';

const express = require('express');
const { pool } = require('../db');

const router = express.Router();

router.post('/', async (req, res, next) => {
  try {
    const { name, email, message } = req.body || {};
    if (!name || !email || !message) {
      return res.status(400).json({ error: 'Vui lòng nhập đầy đủ họ tên, email và nội dung.' });
    }
    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
      return res.status(400).json({ error: 'Email không hợp lệ.' });
    }
    await pool.query(
      `INSERT INTO contacts (name, email, message) VALUES (?,?,?)`,
      [name.trim(), email.trim(), message.trim()]
    );
    res.status(201).json({ message: 'Đã ghi nhận liên hệ.' });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
