import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/auth_bloc.dart';

class LoginScreen extends StatefulWidget {
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override void dispose() { _nameCtrl.dispose(); _phoneCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login / Register')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: BlocListener<AuthBloc, dynamic>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              Navigator.of(context).pop(); // close login after success
            }
          },
          child: Column(children: [
            TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'Full name')),
            SizedBox(height: 8),
            TextField(controller: _phoneCtrl, decoration: InputDecoration(labelText: 'Phone')),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                final name = _nameCtrl.text.trim();
                final phone = _phoneCtrl.text.trim();
                if (name.isEmpty || phone.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Fill fields')));
                  return;
                }
                context.read<AuthBloc>().add(AuthLoginRequested(name: name, phone: phone));
              },
              child: Text('Login / Save'),
            ),
          ]),
        ),
      ),
    );
  }
}
