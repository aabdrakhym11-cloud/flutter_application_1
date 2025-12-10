part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthAuthenticated extends AuthState {
  final String name;
  final String phone;
  AuthAuthenticated({required this.name, required this.phone});
  @override
  List<Object?> get props => [name, phone];
}
class AuthUnauthenticated extends AuthState {}
