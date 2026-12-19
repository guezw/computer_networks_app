part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {
  const HomeEvent();
}

/// Событие: загрузить список IT-терминов (нажатие кнопки «Показать термины»).
final class LoadTermsEvent extends HomeEvent {
  const LoadTermsEvent();
}
