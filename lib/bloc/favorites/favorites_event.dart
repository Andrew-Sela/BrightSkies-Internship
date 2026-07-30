abstract class FavoritesEvent {}

class ToggleFavorite extends FavoritesEvent {
  final int productId;
  ToggleFavorite(this.productId);
}