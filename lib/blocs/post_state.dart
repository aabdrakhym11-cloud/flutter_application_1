part of 'post_bloc.dart';
abstract class PostState {}
class PostInitial extends PostState {}
class PostLoading extends PostState {}
class PostLoaded extends PostState {
  final Map post;
  PostLoaded({required this.post});
}
class PostError extends PostState {
  final String message;
  PostError(this.message);
}
