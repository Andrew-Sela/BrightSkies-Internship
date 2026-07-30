import '../../models/product.dart';

class ShopState {
  final List<Product> products;
  final Map<int, int> cartQuantities;

  ShopState({
    required this.products,
    required this.cartQuantities,
  });

  ShopState copyWith({
    List<Product>? products,
    Map<int, int>? cartQuantities,
  }) {
    return ShopState(
      products: products ?? this.products,
      cartQuantities: cartQuantities ?? this.cartQuantities,
    );
  }

  double get cartTotal {
    double total = 0;
    for (final entry in cartQuantities.entries) {
      final product = products.firstWhere((p) => p.id == entry.key);
      total += product.price * entry.value;
    }
    return total;
  }

  int get cartItemCount {
    return cartQuantities.values.fold(0, (sum, qty) => sum + qty);
  }
}