import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/coffee_repository.dart';
import 'logic/coffee_cubit/coffee_cubit.dart';
import 'logic/favorites_cubit/favorites_cubit.dart';
import 'pages/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.repository});

  final CoffeeRepository repository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => CoffeeCubit(repository)),
        BlocProvider(create: (_) => FavoritesCubit(repository)..load()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Very Good Coffee',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.brown,
          brightness: Brightness.light,
          appBarTheme: const AppBarTheme(
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: FilledButton.styleFrom(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}
