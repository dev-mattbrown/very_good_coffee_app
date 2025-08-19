import 'models/favorite_coffee.dart';
import 'coffee_api_client.dart';
import 'favorites_local_source.dart';

class CoffeeRepository {
  CoffeeRepository(this._api, this._local);
  final CoffeeApiClient _api;
  final FavoritesLocalSource _local;

  Future<String> fetchRandomUrl() => _api.getRandomCoffeeUrl();
  Future<FavoriteCoffee> saveFavorite(String url) => _local.saveFavorite(url);
  List<FavoriteCoffee> getFavorites() => _local.getAll();
  Future<void> removeFavorite(String id) => _local.remove(id);
}
