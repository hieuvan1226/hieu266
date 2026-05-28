'use strict';

const express = require('express');
const { pool } = require('../db');

const router = express.Router();

/**
 * Lấy 1 sản phẩm kèm gallery, features, specs.
 */
async function loadProductDetail(productId) {
  const [productRows] = await pool.query(
    `SELECT * FROM v_products WHERE id = ? LIMIT 1`,
    [productId]
  );
  if (!productRows.length) return null;
  const product = productRows[0];

  const [imgRows] = await pool.query(
    `SELECT image_url FROM product_images
      WHERE product_id = ?
   ORDER BY display_order ASC, id ASC`,
    [productId]
  );
  const [featureRows] = await pool.query(
    `SELECT feature FROM product_features WHERE product_id = ? ORDER BY id ASC`,
    [productId]
  );
  const [specRows] = await pool.query(
    `SELECT spec_key, spec_value FROM product_specs WHERE product_id = ? ORDER BY id ASC`,
    [productId]
  );

  product.images = imgRows.length
    ? imgRows.map((r) => r.image_url)
    : [product.image];
  product.features = featureRows.map((r) => r.feature);
  product.specs = specRows.reduce((acc, r) => {
    acc[r.spec_key] = r.spec_value;
    return acc;
  }, {});
  return product;
}

/**
 * GET /api/products
 * Hỗ trợ query: category, q (search), featured=1, limit, offset
 */
router.get('/', async (req, res, next) => {
  try {
    const { category, q, featured } = req.query;
    const limit = Math.min(Number(req.query.limit) || 100, 200);
    const offset = Math.max(Number(req.query.offset) || 0, 0);

    const where = [];
    const params = [];
    if (category && category !== 'all') {
      where.push('category = ?');
      params.push(category);
    }
    if (featured === '1') {
      where.push('is_featured = 1');
    }
    if (q) {
      where.push('(name LIKE ? OR description LIKE ? OR brand LIKE ? OR sku LIKE ?)');
      const like = `%${q}%`;
      params.push(like, like, like, like);
    }
    const whereSql = where.length ? `WHERE ${where.join(' AND ')}` : '';
    const [rows] = await pool.query(
      `SELECT * FROM v_products ${whereSql} ORDER BY is_featured DESC, created_at DESC LIMIT ? OFFSET ?`,
      [...params, limit, offset]
    );
    res.json({ data: rows, count: rows.length });
  } catch (err) {
    next(err);
  }
});

/**
 * GET /api/products/:id
 */
router.get('/:id', async (req, res, next) => {
  try {
    const product = await loadProductDetail(req.params.id);
    if (!product) return res.status(404).json({ error: 'Không tìm thấy sản phẩm.' });
    // tăng lượt xem (best-effort)
    pool.query('UPDATE products SET views = views + 1 WHERE id = ?', [req.params.id]).catch(() => {});
    res.json({ data: product });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
