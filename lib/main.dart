import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'data/coffee_api_client.dart';
import 'data/coffee_repository.dart';
import 'data/favorites_local_source.dart';
import 'data/models/favorite_coffee.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(FavoriteCoffeeAdapter());
  final favoritesBox = await Hive.openBox<FavoriteCoffee>('favorites');

  final dio = Dio();
  final api = CoffeeApiClient(dio);
  final local = FavoritesLocalSource(dio, favoritesBox);
  final repo = CoffeeRepository(api, local);

  runApp(MyApp(repository: repo));
}
