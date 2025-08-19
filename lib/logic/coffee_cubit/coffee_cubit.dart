import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/coffee_repository.dart';
import 'coffee_state.dart';

class CoffeeCubit extends Cubit<CoffeeState> {
  CoffeeCubit(this._repo) : super(CoffeeInitial());
  final CoffeeRepository _repo;

  Future<void> fetch() async {
    emit(CoffeeLoading());
    try {
      final url = await _repo.fetchRandomUrl();
      emit(CoffeeSuccess(url));
    } catch (e) {
      emit(CoffeeFailure('Could not load coffee. Pull to retry.'));
    }
  }
}
