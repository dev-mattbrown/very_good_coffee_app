import 'package:equatable/equatable.dart';
import '../../data/models/favorite_coffee.dart';

class FavoritesState extends Equatable {
  const FavoritesState(this.items);
  final List<FavoriteCoffee> items;
  @override
  List<Object?> get props => [items];
}
