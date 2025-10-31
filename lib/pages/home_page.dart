import 'package:flutter/material.dart';
import '../models/product.dart';
import 'details_page.dart';
import 'add_product_page.dart';
import 'favorites_page.dart';
import 'cart_page.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> products = [
    Product(name: "iPhone", price: 12000, image: "https://via.placeholder.com/150"),
    Product(name: "Samsung", price: 9000, image: "https://via.placeholder.com/150"),
  ];

  List<Product> favorites = [];
  List<Product> cart = [];

  void addToCart(Product p) {
    setState(() {
      cart.add(p);
    });
  }

  void addToFavorites(Product p) {
    setState(() {
      if (!favorites.contains(p)) {
        favorites.add(p);
      }
      p.isFavorite = true;
    });
  }

  void removeFavorite(Product p) {
    setState(() {
      favorites.remove(p);
      p.isFavorite = false;
    });
  }

  void addProduct(Product p) {
    setState(() {
      products.add(p);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text("Liste des Produits"),
        elevation: 2,
        shadowColor: Colors.black26,
        actions: [
          Badge(
            isLabelVisible: favorites.isNotEmpty,
            label: Text(favorites.length.toString()),
            child: IconButton(
              icon: const Icon(Icons.favorite),
              tooltip: 'Favoris',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FavoritesPage(
                      favorites: favorites,
                      removeFavorite: removeFavorite,
                    ),
                  ),
                );
              },
            ),
          ),
          Badge(
            isLabelVisible: cart.isNotEmpty,
            label: Text(cart.length.toString()),
            child: IconButton(
              icon: const Icon(Icons.shopping_cart),
              tooltip: 'Panier',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CartPage(cart: cart),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final newProduct = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddProductPage()),
          );
          if (newProduct != null) {
            addProduct(newProduct);
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
        tooltip: 'Ajouter un produit',
      ),
      body: AnimatedList(
        initialItemCount: products.length,
        itemBuilder: (context, index, animation) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(1, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOut,
            )),
            child: FadeTransition(
              opacity: animation,
              child: ProductCard(
                product: products[index],
                onAddToCart: addToCart,
                onFavorite: addToFavorites,
              ),
            ),
          );
        },
      ),
    );
  }
}
