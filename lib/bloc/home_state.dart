import 'package:meta/meta.dart';
import '../models/term.dart';

@immutable
abstract class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<Term> terms;
  const HomeLoaded(this.terms);
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}