const productRepository = require("../repositories/products.repository");

async function createProduct({ name, price, stock } = {}) {
    if (typeof stock !== "number" || stock < 0) {
        return { validationError: "Invalid stock value" };
    }

    if (typeof name !== "string" || name.trim() === "") {
        return { validationError: "Invalid product name" };
    }

    if (typeof price !== "number" || price < 0) {
        return { validationError: "Invalid price value" };
    }

    const product = await productRepository.insertProduct({ name, price, stock });
    return { product };
}

function getProduct(id) {
    return productRepository.findProductById(id);
}

function updateProduct(id, fields) {
    return productRepository.updateProduct(id, fields);
}

function deleteProduct(id) {
    return productRepository.deleteProduct(id);
}

module.exports = { createProduct, getProduct, updateProduct, deleteProduct };
