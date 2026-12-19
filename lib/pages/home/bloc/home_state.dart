part of 'home_bloc.dart';

@immutable
sealed class HomeState {
  const HomeState();
}

/// Ничего не загружено (стартовый экран с кнопкой).
final class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Идёт загрузка данных (показываем индикатор).
final class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Успешная загрузка: получен список терминов.
final class HomeLoaded extends HomeState {
  final List<Term> terms;
  const HomeLoaded(this.terms);
}

/// Ошибка при загрузке.
final class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}
