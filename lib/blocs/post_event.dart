part of 'post_bloc.dart';
abstract class PostEvent {}
class FetchPost extends PostEvent {
  final int id;
  FetchPost(this.id);
}
