const express = require("express");
const router = express.Router();
const db = require("./db");

router.post("/registeradmin", async (req, res) => {
  try {
    console.log("BODY:", req.body);

    const { nombre, email, password, telefono } = req.body;

    if (!nombre || !email || !password || !telefono) {
      return res.json({
        success: false,
        message: "Complete todos los campos"
      });
    }

    const [exist] = await db.query(
      "SELECT * FROM loginadmin WHERE email = ?",
      [email]
    );

    if (exist.length > 0) {
      return res.json({
        success: false,
        message: "El loginadmin ya existe"
      });
    }

    await db.query(
      `INSERT INTO loginadmin 
       (nombre, email, password, telefono, estado, created_at, updated_at)
       VALUES (?, ?, ?, ?, 1, NOW(), NOW())`,
      [nombre, email, password, telefono]
    );

    res.json({
      success: true,
      message: "loginadmin creado correctamente"
    });

  } catch (error) {
    console.error("ERROR REGISTER:", error);
    res.status(500).json({
      success: false,
      message: "Error en el servidor"
    });
  }
});


// Login de admin
router.post("/loginadmin", async (req, res) => {
  try {
    const { email, password } = req.body;
    const [rows] = await db.query("SELECT * FROM loginadmin WHERE email = ?", [email]);

    if (rows.length === 0) {
      return res.json({ success: false, message: "Usuario no encontrado" });
    }

    const admin = rows[0];
    if (admin.password !== password) {
      return res.json({ success: false, message: "Contraseña incorrecta" });
    }

    res.json({ success: true, message: "Login correcto" });
  } catch (error) {
    console.error(error);
    res.status(500).json({ success: false, message: "Error en el servidor" });
  }
});

module.exports = router;
