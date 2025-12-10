import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'recommendation_screen.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fio = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  final _months = TextEditingController();

  String _goal = 'gain';
  bool _saving = false;

  @override
  void dispose() {
    _fio.dispose();
    _phone.dispose();
    _city.dispose();
    _months.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reg_fio', _fio.text.trim());
    await prefs.setString('reg_phone', _phone.text.trim());
    await prefs.setString('reg_city', _city.text.trim());
    await prefs.setString('reg_training_months', _months.text.trim());
    await prefs.setString('reg_goal', _goal);

    setState(() => _saving = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => RecommendationScreen(
          fio: _fio.text.trim(),
          phone: _phone.text.trim(),
          city: _city.text.trim(),
          trainingMonths: _months.text.trim(),
          goal: _goal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registration")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                controller: _fio,
                decoration: InputDecoration(labelText: "Имя и Фамилия"),
                validator: (v) => v!.isEmpty ? "Введите ФИО" : null,
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: _phone,
                decoration: InputDecoration(labelText: "Номер телефона"),
                keyboardType: TextInputType.phone,
                validator: (v) => v!.length < 6 ? "Введите корректный номер" : null,
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: _city,
                decoration: InputDecoration(labelText: "Город"),
                validator: (v) => v!.isEmpty ? "Введите город" : null,
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: _months,
                decoration: InputDecoration(labelText: "Сколько месяцев занимаетесь?"),
                keyboardType: TextInputType.number,
                validator: (v) => int.tryParse(v!) == null ? "Введите число" : null,
              ),
              SizedBox(height: 16),

              Text("Goal:", style: TextStyle(fontWeight: FontWeight.bold)),
              RadioListTile(
                title: Text("Gain Mass"),
                value: "gain",
                groupValue: _goal,
                onChanged: (v) => setState(() => _goal = v!),
              ),
              RadioListTile(
                title: Text("Lose Weight"),
                value: "lose",
                groupValue: _goal,
                onChanged: (v) => setState(() => _goal = v!),
              ),
              RadioListTile(
                title: Text("Maintain Weight"),
                value: "maintain",
                groupValue: _goal,
                onChanged: (v) => setState(() => _goal = v!),
              ),

              SizedBox(height: 20),

              _saving
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _submit,
                      child: Text("Submit"),
                    ),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
