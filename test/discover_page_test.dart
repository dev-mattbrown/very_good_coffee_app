import 'package:bloc_test/bloc_test.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:very_good_coffee_app/logic/coffee_cubit/coffee_cubit.dart';
import 'package:very_good_coffee_app/logic/coffee_cubit/coffee_state.dart';
import 'package:very_good_coffee_app/logic/favorites_cubit/favorites_cubit.dart';
import 'package:very_good_coffee_app/logic/favorites_cubit/favorites_state.dart';
import 'package:very_good_coffee_app/pages/discover_page.dart';

class MockCoffeeCubit extends MockCubit<CoffeeState> implements CoffeeCubit {}

class MockFavoritesCubit extends MockCubit<FavoritesState> implements FavoritesCubit {}

void main() {
  late MockCoffeeCubit coffeeCubit;
  late MockFavoritesCubit favoritesCubit;

  setUp(() {
    coffeeCubit = MockCoffeeCubit();
    favoritesCubit = MockFavoritesCubit();
  });

  Widget makeTestable(Widget child) {
    return MaterialApp(
      home: MultiBlocProvider(
        providers: [
          BlocProvider<CoffeeCubit>.value(value: coffeeCubit),
          BlocProvider<FavoritesCubit>.value(value: favoritesCubit),
        ],
        child: child,
      ),
    );
  }

  group('DiscoverPage', () {
    testWidgets('shows initial state widgets when state is CoffeeInitial', (tester) async {
      when(() => coffeeCubit.state).thenReturn(CoffeeInitial());

      await tester.pumpWidget(makeTestable(const DiscoverPage()));

      expect(find.text('Welcome to Coffee Discovery'), findsOneWidget);
      expect(find.text('Start your journey to find the perfect coffee'), findsOneWidget);
      expect(find.text('Start Discovering'), findsOneWidget);
      expect(find.byIcon(Icons.coffee_rounded), findsOneWidget);
    });

    testWidgets('shows coffee image when state is CoffeeSuccess', (tester) async {
      const testUrl = 'https://coffee.alexflipnote.dev/coffee.jpg';
      when(() => coffeeCubit.state).thenReturn(const CoffeeSuccess(testUrl));

      await tester.pumpWidget(makeTestable(const DiscoverPage()));

      expect(find.byType(CachedNetworkImage), findsOneWidget);
      expect(find.text('Discover Coffee'), findsOneWidget);
      expect(find.text('Find your perfect cup'), findsOneWidget);
      expect(find.text('New Coffee'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('triggers fetch when Start Discovering button is tapped', (tester) async {
      when(() => coffeeCubit.state).thenReturn(CoffeeInitial());
      when(() => coffeeCubit.fetch()).thenAnswer((_) async {});

      await tester.pumpWidget(makeTestable(const DiscoverPage()));
      await tester.tap(find.text('Start Discovering'));
      await tester.pump();

      verify(() => coffeeCubit.fetch()).called(1);
    });

    testWidgets('triggers fetch when New Coffee button is tapped', (tester) async {
      const testUrl = 'https://coffee.alexflipnote.dev/coffee.jpg';
      when(() => coffeeCubit.state).thenReturn(const CoffeeSuccess(testUrl));
      when(() => coffeeCubit.fetch()).thenAnswer((_) async {});

      await tester.pumpWidget(makeTestable(const DiscoverPage()));
      await tester.tap(find.text('New Coffee'));
      await tester.pump();

      verify(() => coffeeCubit.fetch()).called(1);
    });
  });
}
