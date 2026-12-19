import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../../../data/terms_data.dart';
import '../../../models/term.dart';

part 'home_event.dart';
part 'home_state.dart';

/// BLoC страницы HomePage: принимает события (Events),
/// преобразует их и выдаёт новое состояние (State).
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  /// Начальное состояние при создании блока — данные ещё не загружены.
  HomeBloc() : super(const HomeInitial()) {
    // Регистрируем обработчик события LoadTermsEvent.
    on<LoadTermsEvent>(_onLoadTerms);
  }

  /// Обработчик события «загрузить список терминов».
  Future<void> _onLoadTerms(
    LoadTermsEvent event,
    Emitter<HomeState> emit,
  ) async {
    // 1. Показываем индикатор загрузки.
    emit(const HomeLoading());
    try {
      // Имитация задержки запроса к внешнему источнику данных
      // (внешний слой данных в этой работе не подключается).
      await Future.delayed(const Duration(milliseconds: 500));
      // 2. Успешная загрузка: отдаём список терминов из мок-коллекции.
      emit(HomeLoaded(terms));
    } catch (e) {
      // 3. Ошибка: отдаём сообщение об ошибке.
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
