import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth_bloc.dart';
import 'second_screen.dart';
import 'registration_screen.dart';
import 'news_page.dart';
import 'animation_page.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('All About Balance', style: TextStyle(fontSize: 26)),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SecondScreen())),
              child: Text('Stock and Price'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationScreen())),
              child: Text('Order Here'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen())),
              child: Text('Login (BLoC)'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                // open news
                Navigator.push(context, MaterialPageRoute(builder: (_) => NewsPage()));
              },
              child: Text('News'),
            ),
            SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AnimationPage())),
              child: Text('Animation Demo'),
            ),
          ]),
        ),
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          String name = 'Guest';
          String phone = 'aab.kz@gmail.com';
          bool authed = false;
          if (state is AuthAuthenticated) { name = state.name; phone = state.phone; authed = true; }
          return ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text(name),
                accountEmail: Text(phone),
                currentAccountPicture: CircleAvatar(child: Icon(Icons.fitness_center)),
              ),
              ListTile(leading: Icon(Icons.price_check), title: Text('Stock & Price'), onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => SecondScreen()));
              }),
              ListTile(leading: Icon(Icons.article), title: Text('News'), onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => NewsPage()));
              }),
              ListTile(leading: Icon(Icons.animation), title: Text('Animation'), onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => AnimationPage()));
              }),
              Divider(),
              authed
                ? ListTile(leading: Icon(Icons.logout), title: Text('Logout'), onTap: () => context.read<AuthBloc>().add(AuthLogout()))
                : ListTile(leading: Icon(Icons.login), title: Text('Login'), onTap: () {
                    Navigator.pop(context);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
                  }),
            ],
          );
        },
      ),
    );
  }
}
