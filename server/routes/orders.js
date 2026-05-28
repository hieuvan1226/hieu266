'use strict';

const express = require('express');
const { pool } = require('../db');

const router = express.Router();

function generateOrderCode() {
  const now = new Date();
  const stamp = now.toISOString().replace(/[-:.TZ]/g, '').slice(0, 14);
  const rand = Math.floor(Math.random() * 9000 + 1000);
  return `HK${stamp}${rand}`;
}

/**
 * POST /api/orders
 * Body: {
 *   customer: { name, email, phone, address, payment, note },
 *   items:    [ { productId, quantity } ]
 * }
 */
router.post('/', async (req, res, next) => {
  const { customer, items } = req.body || {};
  if (!customer || !customer.name || !customer.email || !customer.phone || !customer.address) {
    return res.status(400).json({ error: 'Thiếu thông tin khách hàng.' });
  }
  if (!Array.isArray(items) || items.length === 0) {
    return res.status(400).json({ error: 'Đơn hàng không có sản phẩm nào.' });
  }

  const conn = await pool.getConnection();
  try {
    await conn.beginTransaction();

    // Lấy giá hiện tại từ DB để tránh client gửi sai giá
    const ids = items.map((it) => it.productId);
    const [productRows] = await conn.query(
      `SELECT id, name, price, stock FROM products WHERE id IN (?)`,
      [ids]
    );
    const productMap = new Map(productRows.map((p) => [p.id, p]));

    const orderItems = [];
    let total = 0;
    for (const it of items) {
      const product = productMap.get(it.productId);
      if (!product) {
        await conn.rollback();
        return res.status(400).json({ error: `Sản phẩm không tồn tại: ${it.productId}` });
      }
      const qty = Math.max(1, Number(it.quantity) || 1);
      const subtotal = Number(product.price) * qty;
      total += subtotal;
      orderItems.push({
        productId: product.id,
        productName: product.name,
        unitPrice: product.price,
        quantity: qty,
        subtotal,
      });
    }

    const orderCode = generateOrderCode();
    const [orderResult] = await conn.query(
      `INSERT INTO orders
        (order_code, customer_name, customer_email, customer_phone,
         customer_address, payment_method, note, total_amount)
       VALUES (?,?,?,?,?,?,?,?)`,
      [
        orderCode,
        customer.name,
        customer.email,
        customer.phone,
        customer.address,
        customer.payment || 'Chuyển khoản',
        customer.note || null,
        total,
      ]
    );
    const orderId = orderResult.insertId;

    const itemRows = orderItems.map((it) => [
      orderId, it.productId, it.productName, it.unitPrice, it.quantity, it.subtotal,
    ]);
    await conn.query(
      `INSERT INTO order_items
         (order_id, product_id, product_name, unit_price, quantity, subtotal)
       VALUES ?`,
      [itemRows]
    );

    // Trừ tồn kho (best-effort, không cho âm)
    for (const it of orderItems) {
      await conn.query(
        `UPDATE products SET stock = GREATEST(stock - ?, 0) WHERE id = ?`,
        [it.quantity, it.productId]
      );
    }

    await conn.commit();
    res.status(201).json({
      data: { orderCode, orderId, total, items: orderItems },
      message: 'Đặt hàng thành công.',
    });
  } catch (err) {
    await conn.rollback();
    next(err);
  } finally {
    conn.release();
  }
});

router.get('/:code', async (req, res, next) => {
  try {
    const [orderRows] = await pool.query(
      `SELECT * FROM orders WHERE order_code = ? LIMIT 1`,
      [req.params.code]
    );
    if (!orderRows.length) return res.status(404).json({ error: 'Không tìm thấy đơn hàng.' });
    const order = orderRows[0];
    const [itemRows] = await pool.query(
      `SELECT product_id, product_name, unit_price, quantity, subtotal
         FROM order_items WHERE order_id = ?`,
      [order.id]
    );
    res.json({ data: { ...order, items: itemRows } });
  } catch (err) {
    next(err);
  }
});

module.exports = router;
