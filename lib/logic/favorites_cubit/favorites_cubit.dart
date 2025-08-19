import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/coffee_repository.dart';
import '../../data/models/favorite_coffee.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit(this._repo) : super(const FavoritesState([]));
  final CoffeeRepository _repo;

  void load() => emit(FavoritesState(_repo.getFavorites()));

  Future<FavoriteCoffee?> save(String url) async {
    try {
      final fav = await _repo.saveFavorite(url);
      load();
      return fav;
    } catch (_) {
      return null;
    }
  }

  Future<void> remove(String id) async {
    await _repo.removeFavorite(id);
    load();
  }
}
