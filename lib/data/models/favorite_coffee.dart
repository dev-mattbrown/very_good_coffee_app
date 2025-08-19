import 'package:hive/hive.dart';
part 'favorite_coffee.g.dart';

@HiveType(typeId: 0)
class FavoriteCoffee extends HiveObject {
  FavoriteCoffee({required this.id, required this.remoteUrl, required this.localPath, required this.savedAt});

  @HiveField(0)
  final String id;

  @HiveField(1)
  final String remoteUrl;

  @HiveField(2)
  final String localPath;

  @HiveField(3)
  final DateTime savedAt;
}
