const pool = require("../db");

async function insertProduct({ name, price, stock }) {
    const result = await pool.query(
        "INSERT INTO products (name, price, stock) VALUES ($1, $2, $3) RETURNING *",
        [name, price, stock]
    );
    return result.rows[0];
}

async function findProductById(id) {
    const result = await pool.query("SELECT * FROM products WHERE id = $1", [id]);
    return result.rows[0] ?? null;
}

async function updateProduct(id, { name, price, stock }) {
    const result = await pool.query(
        "UPDATE products SET name = $1, price = $2, stock = $3 WHERE id = $4 RETURNING *",
        [name, price, stock, id]
    );
    return result.rows[0] ?? null;
}

async function deleteProduct(id) {
    const result = await pool.query("DELETE FROM products WHERE id = $1 RETURNING *", [id]);
    return result.rows[0] ?? null;
}

module.exports = { insertProduct, findProductById, updateProduct, deleteProduct };
