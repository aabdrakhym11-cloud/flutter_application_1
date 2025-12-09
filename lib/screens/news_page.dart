import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/news_bloc.dart';
import '../blocs/post_bloc.dart';
import 'post_page.dart';

class NewsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<NewsBloc>()..add(FetchNews()),
      child: Scaffold(
        appBar: AppBar(title: Text('News (jsonplaceholder)')),
        body: BlocBuilder<NewsBloc, dynamic>(
          builder: (context, state) {
            if (state is NewsLoading) return Center(child: CircularProgressIndicator());
            if (state is NewsError) return Center(child: Text('Error: ${state.message}'));
            if (state is NewsLoaded) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (ctx, i) {
                  final post = state.posts[i];
                  return ListTile(
                    title: Text(post['title']),
                    subtitle: Text(post['body'], maxLines: 2, overflow: TextOverflow.ellipsis),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => BlocProvider(
                        create: (_) => PostBloc()..add(FetchPost(post['id'])),
                        child: PostPage(),
                      )));
                    },
                  );
                },
              );
            }
            return Center(child: Text('No data'));
          },
        ),
      ),
    );
  }
}
