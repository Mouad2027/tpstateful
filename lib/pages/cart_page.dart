import 'package:flutter/material.dart';
import '../models/product.dart';

class CartPage extends StatelessWidget {
  final List<Product> cart;

  const CartPage({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Panier")),
      body: ListView.builder(
        itemCount: cart.length,
        itemBuilder: (_, i) {
          return ListTile(
            leading: Image.network(cart[i].image),
            title: Text(cart[i].name),
            subtitle: Text("${cart[i].price} DHS"),
          );
        },
      ),
    );
  }
}
