import 'package:meta/meta.dart';

@immutable
abstract class HomeEvent {
  const HomeEvent();
}

class LoadTermsEvent extends HomeEvent {
  const LoadTermsEvent();
}