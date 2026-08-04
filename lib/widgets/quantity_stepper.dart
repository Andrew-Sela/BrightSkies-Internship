import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/shop/shop_bloc.dart';
import '../bloc/shop/shop_event.dart';
import '../bloc/shop/shop_state.dart';

class QuantityStepper extends StatelessWidget {
  final int productId;

  const QuantityStepper({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopBloc, ShopState>(
      builder: (context, state) {
        final quantity = state.cartQuantities[productId] ?? 0;

        if (quantity == 0) {
          return ElevatedButton(
            onPressed: () {
              context.read<ShopBloc>().add(IncrementQuantity(productId));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
            child: const Text(
              'Add to Cart',
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  context.read<ShopBloc>().add(DecrementQuantity(productId));
                },
                icon: const Icon(Icons.remove, color: Colors.white, size: 18),
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
              Text(
                '$quantity',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () {
                  context.read<ShopBloc>().add(IncrementQuantity(productId));
                },
                icon: const Icon(Icons.add, color: Colors.white, size: 18),
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
            ],
          ),
        );
      },
    );
  }
}
