const express = require('express');
const cors=require('cors');
const app = express();
const PORT = process.PORT||3000;
const{Pool}=require ('pg');

const connectionString='postgresql://fadwahassoun_user:aa32snkdZ25LEtUpICuz6ht4xFYjY3Ry@dpg-d5daoj75r7bs73bri60g-a.oregon-postgres.render.com/fadwahassoun'
const pool=new Pool({
    connectionString:connectionString,
    ssl:{
        rejectUnauthorized:false
    }
})
const products = [
  { id: 1,
     title: 'Watch',
      price: 299, 
      image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30' 
    },
  { id: 2, 
    title: 'headphones',
     price: 150,
      image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e' 
    },
   { id: 3,
     title: 'Glasses',
      price: 350,
      image:'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500'
    },
   { id: 4,
     title: 'Shoes',
      price: 150,
      image:'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500'
    },
];
app.get ('/api/products',(req,res)=>{
    res.json(products);
});
app.use(express.json());
app.post('/api/products',(req,res)=>{
    const newProduct=req.body;
    products.push(newProduct);
    console.log("A new product has been added"),
    res.status(201).json({
        message:"Successfully added",
        product:newProduct
    });
})

app.listen(PORT,()=>{
    console.log(`Server is running on port ${PORT}`);
})

