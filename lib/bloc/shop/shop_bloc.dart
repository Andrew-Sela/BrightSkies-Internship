import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/product_repository.dart';
import 'shop_event.dart';
import 'shop_state.dart';

class ShopBloc extends Bloc<ShopEvent, ShopState> {
  final ProductRepository repository;

  ShopBloc({required this.repository}) : super(ShopState.initial()) {
    on<LoadProducts>(_onLoadProducts);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
  }

  void _onLoadProducts(LoadProducts event, Emitter<ShopState> emit) async {
    emit(state.copyWith(status: ShopStatus.loading));
    try {
      final products = await repository.getProducts(limit: 20);
      emit(state.copyWith(status: ShopStatus.loaded, products: products));
    } catch (e) {
      emit(state.copyWith(
        status: ShopStatus.error,
        errorMessage: e.toString(),
      ));
    }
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