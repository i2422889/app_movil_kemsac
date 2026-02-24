const mysql = require("mysql2/promise");

const db = mysql.createPool({
  host: "localhost",
  user: "root",
  password: "", // pon tu contraseña si tienes
  database: "kemsac_mivil",
});

async function testConnection() {
  try {
    const connection = await db.getConnection();
    console.log("✅ Conectado a la base de datos");
    connection.release();
  } catch (error) {
    console.error("❌ Error conectando a la base de datos:", error.message);
  }
}

testConnection();

module.exports = db;


