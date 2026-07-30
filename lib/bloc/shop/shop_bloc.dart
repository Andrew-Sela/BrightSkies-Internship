import 'package:flutter_bloc/flutter_bloc.dart';
import '../../models/product.dart';
import 'shop_event.dart';
import 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  ShopBloc() : super(ShopState(products: [], cartQuantities: {})) {
    on<LoadProducts>(_onLoadProducts);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
  }

  void _onLoadProducts(LoadProducts event, Emitter<ShopState> emit) {
    final initialProducts = [
      const Product(
        id: 1,
        name: 'Nike Air Max Pulse',
        description: "Men's Running Shoes",
        price: 159.99,
        imageUrl: 'assets/images/shoe_1.webp',
        discountPercent: 20,
      ),
      const Product(
        id: 2,
        name: 'Adidas Ultraboost',
        description: "Women's Training Shoes",
        price: 189.99,
        imageUrl: 'assets/images/shoe_2.webp',
      ),
      const Product(
        id: 3,
        name: 'Puma RS-X',
        description: "Unisex Casual Sneakers",
        price: 129.99,
        imageUrl: 'assets/images/shoe_3.webp',
        discountPercent: 15,
      ),
      const Product(
        id: 4,
        name: 'New Balance 550',
        description: "Retro Basketball Shoes",
        price: 149.99,
        imageUrl: 'assets/images/shoe_4.webp',
      ),
    ];
    emit(state.copyWith(products: initialProducts));
  }

  void _onIncrementQuantity(IncrementQuantity event, Emitter<ShopState> emit) {
    final updatedCart = Map<int, int>.from(state.cartQuantities);
    updatedCart[event.productId] = (updatedCart[event.productId] ?? 0) + 1;
    emit(state.copyWith(cartQuantities: updatedCart));
  }

  void _onDecrementQuantity(DecrementQuantity event, Emitter<ShopState> emit) {
    final updatedCart = Map<int, int>.from(state.cartQuantities);
    final currentQty = updatedCart[event.productId] ?? 0;
    if (currentQty <= 1) {
      updatedCart.remove(event.productId);
    } else {
      updatedCart[event.productId] = currentQty - 1;
    }
    emit(state.copyWith(cartQuantities: updatedCart));
  }
}
