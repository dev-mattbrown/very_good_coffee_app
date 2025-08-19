import 'dart:io';
import 'package:dio/dio.dart';
import 'package:hive/hive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import 'models/favorite_coffee.dart';

class FavoritesLocalSource {
  FavoritesLocalSource(this._dio, this._box);
  final Dio _dio;
  final Box<FavoriteCoffee> _box;

  Future<FavoriteCoffee> saveFavorite(String remoteUrl) async {
    final dir = await getApplicationDocumentsDirectory();
    final id = const Uuid().v4();
    final filename = '$id.jpg';
    final savePath = p.join(dir.path, filename);

    await _dio.download(remoteUrl, savePath);
    final fav = FavoriteCoffee(id: id, remoteUrl: remoteUrl, localPath: savePath, savedAt: DateTime.now());
    await _box.put(id, fav);
    return fav;
  }

  List<FavoriteCoffee> getAll() => _box.values.toList();

  Future<void> remove(String id) async {
    final fav = _box.get(id);
    if (fav != null) {
      final file = File(fav.localPath);
      if (await file.exists()) await file.delete();
      await _box.delete(id);
    }
  }
}
