import 'package:equatable/equatable.dart';

sealed class CoffeeState extends Equatable {
  const CoffeeState();
  @override
  List<Object?> get props => [];
}

class CoffeeInitial extends CoffeeState {}

class CoffeeLoading extends CoffeeState {}

class CoffeeSuccess extends CoffeeState {
  const CoffeeSuccess(this.url);
  final String url;
  @override
  List<Object?> get props => [url];
}

class CoffeeFailure extends CoffeeState {
  const CoffeeFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
