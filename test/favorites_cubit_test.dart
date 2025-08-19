import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee_app/data/coffee_repository.dart';
import 'package:very_good_coffee_app/data/models/favorite_coffee.dart';
import 'package:very_good_coffee_app/logic/favorites_cubit/favorites_cubit.dart';
import 'package:very_good_coffee_app/logic/favorites_cubit/favorites_state.dart';

class MockCoffeeRepository extends Mock implements CoffeeRepository {}

void main() {
  late MockCoffeeRepository repo;
  late FavoritesCubit cubit;

  setUp(() {
    repo = MockCoffeeRepository();
    cubit = FavoritesCubit(repo);
  });

  test('initial state is empty list', () {
    expect(cubit.state, const FavoritesState([]));
  });

  blocTest<FavoritesCubit, FavoritesState>(
    'load() emits updated favorites',
    build: () {
      when(
        () => repo.getFavorites(),
      ).thenReturn([FavoriteCoffee(id: '1', remoteUrl: 'url', localPath: '/tmp/file.jpg', savedAt: DateTime.now())]);
      return cubit;
    },
    act: (c) => c.load(),
    expect: () => [isA<FavoritesState>().having((s) => s.items.length, 'length', 1)],
  );
}
