require("dotenv").config();
const express = require("express");
const cors = require("cors"); // <- IMPORTAR CORS
const app = express();

// Middlewares
app.use(cors());
app.use(express.json());

// Rutas
app.get("/", (req, res) => {
    res.json({ message: "Servidor funcionando " });
});
app.use("/api/auth", require("./auth"));

// Puerto
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Servidor corriendo en puerto ${PORT}`);
});
