import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:http/http.dart' as http;

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  NewsBloc(): super(NewsInitial()) {
    on<FetchNews>(_onFetch);
  }

  Future<void> _onFetch(FetchNews e, Emitter<NewsState> emit) async {
    emit(NewsLoading());
    try {
      final resp = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      if (resp.statusCode == 200) {
        final List data = jsonDecode(resp.body);
        emit(NewsLoaded(posts: data.take(20).toList()));
      } else {
        emit(NewsError('Status ${resp.statusCode}'));
      }
    } catch (err) {
      emit(NewsError(err.toString()));
    }
  }
}

