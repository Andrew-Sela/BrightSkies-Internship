import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/shop/shop_bloc.dart';
import '../bloc/shop/shop_state.dart';
import '../bloc/favorites/favorites_bloc.dart';
import '../bloc/favorites/favorites_state.dart';
import '../widgets/product_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: BlocBuilder<ShopBloc, ShopState>(
        builder: (context, shopState) {
          return BlocBuilder<FavoritesBloc, FavoritesState>(
            builder: (context, favoritesState) {
              final favoriteProducts = shopState.products
                  .where((product) =>
                  favoritesState.favoriteIds.contains(product.id))
                  .toList();

              if (favoriteProducts.isEmpty) {
                return const Center(
                  child: Text(
                    'No favorites yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: favoriteProducts.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.5,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: favoriteProducts[index]);
                },
              );
            },
          );
        },
      ),
    );
  }
}