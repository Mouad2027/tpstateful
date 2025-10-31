import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesPage extends StatelessWidget {
  final List<Product> favorites;
  final Function(Product) removeFavorite;

  const FavoritesPage({
    super.key,
    required this.favorites,
    required this.removeFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoris")),
      body: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (_, i) {
          return ListTile(
            leading: Image.network(favorites[i].image),
            title: Text(favorites[i].name),
            subtitle: Text("${favorites[i].price} DHS"),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => removeFavorite(favorites[i]),
            ),
          );
        },
      ),
    );
  }
}
