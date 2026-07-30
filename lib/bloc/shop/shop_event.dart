abstract class ShopEvent {}

class LoadProducts extends ShopEvent {}

class IncrementQuantity extends ShopEvent {
  final int productId;
  IncrementQuantity(this.productId);
}

class DecrementQuantity extends ShopEvent {
  final int productId;
  DecrementQuantity(this.productId);
}