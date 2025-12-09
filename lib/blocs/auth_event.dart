part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String name;
  final String phone;
  AuthLoginRequested({required this.name, required this.phone});
  @override List<Object?> get props => [name, phone];
}

class AuthLogout extends AuthEvent {}
class AuthLogin extends AuthEvent {}