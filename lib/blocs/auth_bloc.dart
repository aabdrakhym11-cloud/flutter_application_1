// lib/blocs/auth_bloc.dart

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    // подписываемся на реальные имена событий
    on<AuthLoginRequested>(_onLogin);
    on<AuthLogout>(_onLogout);
  }

  /// Инициирует загрузку сохранённых данных (вызывай при создании BLoC)
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('reg_fio');
    final phone = prefs.getString('reg_phone');
    if (name != null && phone != null) {
      // если есть данные — ставим событие входа
      add(AuthLoginRequested(name: name, phone: phone));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onLogin(AuthLoginRequested event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reg_fio', event.name);
    await prefs.setString('reg_phone', event.phone);
    emit(AuthAuthenticated(name: event.name, phone: event.phone));
  }

  Future<void> _onLogout(AuthLogout event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('reg_fio');
    await prefs.remove('reg_phone');
    await prefs.remove('reg_goal');
    await prefs.remove('reg_city');
    await prefs.remove('reg_training_months');
    await Future.delayed(Duration(milliseconds: 150));
    emit(AuthUnauthenticated());
  }
}
