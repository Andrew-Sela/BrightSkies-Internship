import '../../models/product.dart';

enum ShopStatus { initial, loading, loaded, error }

class ShopState {
  final ShopStatus status;
  final List<Product> products;
  final Map<int, int> cartQuantities;
  final String? errorMessage;

  ShopState({
    required this.status,
    required this.products,
    required this.cartQuantities,
    this.errorMessage,
  });

  factory ShopState.initial() {
    return ShopState(
      status: ShopStatus.initial,
      products: [],
      cartQuantities: {},
    );
  }

  ShopState copyWith({
    ShopStatus? status,
    List<Product>? products,
    Map<int, int>? cartQuantities,
    String? errorMessage,
  }) {
    return ShopState(
      status: status ?? this.status,
      products: products ?? this.products,
      cartQuantities: cartQuantities ?? this.cartQuantities,
      errorMessage: errorMessage ?? this.errorMessage,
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