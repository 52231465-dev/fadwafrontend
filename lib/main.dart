import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import './providers/cart_provider.dart';
import './screens/products_overview_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (ctx) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FADWA SHOP',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),

      home: ProductsOverviewScreen(),
    );
  }
}

// 2. واجهة المتجر
