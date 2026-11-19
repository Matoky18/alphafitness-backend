const express = require("express");
const app = express ();
const productRoutes = require("./routes/products.routes");
const errorMiddleware = require("./middlewares/error.middleware");

app.use(express.json());


app.use((req,res,next)=>{
    const method = req.method;
    const url = req.url;
    console.log(method, url)
    next();
})

app.use(productRoutes);

app.use((req,res)=>{
    res.status(404).json({
        error: "Route not found"
    })
})

app.use(errorMiddleware);

app.listen(3000,()=>{
    console.log("Server is running on port 3000");
});
