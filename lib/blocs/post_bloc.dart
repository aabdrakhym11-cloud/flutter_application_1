import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

part 'post_event.dart';
part 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc(): super(PostInitial()) {
    on<FetchPost>(_onFetch);
  }

  Future<void> _onFetch(FetchPost e, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      final resp = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts/${e.id}'));
      if (resp.statusCode == 200) {
        final Map data = jsonDecode(resp.body);
        emit(PostLoaded(post: data));
      } else {
        emit(PostError('Status ${resp.statusCode}'));
      }
    } catch (err) {
      emit(PostError(err.toString()));
    }
  }
}
