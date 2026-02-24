const express = require('express');
const router = express.Router();
const db = require('../config/db');

/*
=========================================
1️⃣ BUSCAR PRODUCTO POR CODIGO DE BARRAS
=========================================
*/
router.get('/producto/:codigo', (req, res) => {
    const { codigo } = req.params;

    const sql = "SELECT * FROM productos WHERE codigo_barras = ?";
    db.query(sql, [codigo], (err, result) => {
        if (err) return res.status(500).json(err);

        if (result.length === 0) {
            return res.status(404).json({ mensaje: "Producto no encontrado" });
        }

        res.json(result[0]);
    });
});


/*
=========================================
2️⃣ REGISTRAR VENTA COMPLETA
=========================================
*/
router.post('/crear', (req, res) => {

    const { id_cliente, metodo_pago, productos } = req.body;

    if (!productos || productos.length === 0) {
        return res.status(400).json({ mensaje: "No hay productos en la venta" });
    }

    let total = 0;
    productos.forEach(p => {
        total += p.precio * p.cantidad;
    });

    // Insertar venta
    const sqlVenta = `
        INSERT INTO ventas (id_cliente, total, metodo_pago)
        VALUES (?, ?, ?)
    `;

    db.query(sqlVenta, [id_cliente || null, total, metodo_pago], (err, result) => {
        if (err) return res.status(500).json(err);

        const id_venta = result.insertId;

        productos.forEach(producto => {

            // Insertar detalle
            const sqlDetalle = `
                INSERT INTO detalle_venta (id_venta, id_producto, cantidad, precio)
                VALUES (?, ?, ?, ?)
            `;

            db.query(sqlDetalle, [
                id_venta,
                producto.id_producto,
                producto.cantidad,
                producto.precio
            ]);

            // Descontar stock
            const sqlStock = `
                UPDATE productos
                SET stock = stock - ?
                WHERE id_producto = ?
            `;

            db.query(sqlStock, [
                producto.cantidad,
                producto.id_producto
            ]);
        });

        res.json({
            mensaje: "✅ Venta registrada correctamente",
            id_venta: id_venta,
            total: total
        });
    });
});

module.exports = router;
