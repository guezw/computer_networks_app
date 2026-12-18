import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/terms_data.dart';
import '../models/term.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<LoadTermsEvent>(_onLoadTerms);
  }

  Future<void> _onLoadTerms(LoadTermsEvent event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    try {
      await Future.delayed(const Duration(milliseconds: 800)); // Имитация задержки
      emit(HomeLoaded(terms));
    } catch (e) {
      emit(const HomeError("Ошибка загрузки"));
    }
  }
}