import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import './product_detail_screen.dart';

class ProductsOverviewScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'title': 'Watch',
      'price': '299',
      'image':
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500',
    },
    {
      'title': 'Headphones',
      'price': '150',
      'image':
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500',
    },
    {
      'title': 'Glasses',
      'price': '80',
      'image':
          'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=500',
    },
    {
      'title': 'Shoes',
      'price': '450',
      'image':
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FADWA SHOP'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        actions: [
          Consumer<CartProvider>(
            builder: (_, cart, _) => Badge(
              label: Text(cart.itemsCount.toString()),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {},
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 0.6,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (ctx, i) => Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(10),
                  ),
                  child: Image.network(
                    products[i]['image'],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  children: [
                    Text(
                      products[i]['title'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                    Text(
                      '\$${products[i]['price']}',
                      style: const TextStyle(fontSize: 10),
                    ),
                    const SizedBox(height: 5),

                    SizedBox(
                      width: double.infinity,
                      height: 30,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          backgroundColor: Colors.blueAccent,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailScreen(product: products[i]),
                            ),
                          );
                        },
                        child: const Text(
                          'ADD',
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
