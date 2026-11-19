const productService = require("../services/products.service");

async function createProduct(req, res, next) {
    try {
        const { product, validationError } = await productService.createProduct(req.body);

        if (validationError) {
            return res.status(400).json({ error: validationError });
        }

        return res.status(201).json(product);
    } catch (error) {
        next(error);
    }
}

async function getProduct(req, res, next) {
    try {
        const product = await productService.getProduct(req.params.id);
        if (!product) {
            return res.status(404).json({ error: "Product not found" });
        }
        return res.json(product);
    } catch (error) {
        next(error);
    }
}

async function updateProduct(req, res, next) {
    try {
        const product = await productService.updateProduct(req.params.id, req.body);
        if (!product) {
            return res.status(404).json({ error: "Product not found" });
        }
        return res.json(product);
    } catch (error) {
        next(error);
    }
}

async function deleteProduct(req, res, next) {
    try {
        const deletedProduct = await productService.deleteProduct(req.params.id);
        if (!deletedProduct) {
            return res.status(404).json({ error: "Product not found" });
        }
        return res.json({
            message: "Product deleted successfully",
            deletedProduct
        });
    } catch (error) {
        next(error);
    }
}

module.exports = { createProduct, getProduct, updateProduct, deleteProduct };
