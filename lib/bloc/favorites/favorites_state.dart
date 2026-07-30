class FavoritesState {
  final Set<int> favoriteIds;

  FavoritesState({required this.favoriteIds});

  FavoritesState copyWith({Set<int>? favoriteIds}) {
    return FavoritesState(
      favoriteIds: favoriteIds ?? this.favoriteIds,
    );
  }
}