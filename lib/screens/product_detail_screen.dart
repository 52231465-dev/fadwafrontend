import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int quantity = 1; 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product['title'])),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(widget.product['image'] ?? widget.product['imageUrl'], fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(widget.product['title'], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text('\$${widget.product['price']}', style: const TextStyle(fontSize: 20, color: Colors.grey)),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () { if (quantity > 1) setState(() => quantity--); },
                ),
                Text('$quantity', style: const TextStyle(fontSize: 25)),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () => setState(() => quantity++),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15)),
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Added$quantity from${widget.product['title']}'))
                );
              },
              child: const Text('confirm the addition'),
            )
          ],
        ),
      ),
    );
  }
}