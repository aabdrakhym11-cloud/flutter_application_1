import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/post_bloc.dart';

class PostPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Post')),
      body: BlocBuilder<PostBloc, dynamic>(
        builder: (context, state) {
          if (state is PostLoading) return Center(child: CircularProgressIndicator());
          if (state is PostError) return Center(child: Text('Error: ${state.message}'));
          if (state is PostLoaded) {
            final post = state.post;
            return Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(post['title'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Text(post['body']),
            ]));
          }
          return Center(child: Text('Tap a post'));
        },
      ),
    );
  }
}
