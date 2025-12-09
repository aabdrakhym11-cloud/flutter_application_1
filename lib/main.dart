import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AAB Proteins',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.pink),
      home: MyHomePage(),
    );
  }
}

// ---------------- Home ----------------
class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool showFirstImage = true;

  @override
  Widget build(BuildContext context) {
    final bgImage = showFirstImage ? 'assets/images/1.jpg' : 'assets/images/2.jpg';

    return Scaffold(
      appBar: AppBar(
        title: Text('Discount 20%'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              bgImage,
              fit: BoxFit.cover,
            ),
          ),

          // Dark overlay
          Container(color: Colors.black.withOpacity(0.5)),

          // Content
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('All About Balance', style: TextStyle(fontSize: 24, color: Colors.white)),
                  SizedBox(height: 20),
                  Container(
                    color: Colors.blue,
                    height: 100,
                    width: 200,
                    child: Center(
                      child: Text('AAB proteins', style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                  ),
                  SizedBox(height: 20),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('WhatsApp: 87752970000', style: TextStyle(color: Colors.white)),
                    SizedBox(width: 10),
                    Icon(Icons.fitness_center_outlined, color: Colors.white),
                  ]),
                  SizedBox(height: 20),
                  Text('AAB proteins by BioTechUSA', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 30),

                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Instagram clicked! (placeholder)')));
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Color.fromARGB(255, 202, 48, 99), fixedSize: Size(200, 50)),
                    child: Text('Instagram', style: TextStyle(fontSize: 16, color: Colors.yellow)),
                  ),

                  SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => SecondScreen()));
                    },
                    style: TextButton.styleFrom(fixedSize: Size(200, 50), backgroundColor: Colors.transparent),
                    child: Text('Stock and Price', style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 167, 212, 235))),
                  ),

                  SizedBox(height: 10),

                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => RegistrationScreen()));
                    },
                    style: OutlinedButton.styleFrom(fixedSize: Size(200, 50), side: BorderSide(color: Colors.black), backgroundColor: Colors.transparent),
                    child: Text('Order Here', style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 2, 182, 11))),
                  ),

                  SizedBox(height: 12),

                  TextButton.icon(
                    onPressed: () {
                      setState(() => showFirstImage = !showFirstImage);
                    },
                    icon: Icon(Icons.image, color: Colors.white),
                    label: Text('Toggle background', style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- SecondScreen (user's stock & price) ----------------
class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Stock and Price'),
          bottom: TabBar(tabs: [
            Tab(
              icon: Icon(Icons.medication),
              text: 'Proteins',
            ),
            Tab(
              icon: Icon(Icons.currency_pound),
              text: 'Price',
            ),
          ]),
        ),
        drawer: Drawer(
          child: ListView(
            children: <Widget>[
              DrawerHeader(
                margin: EdgeInsets.zero,
                padding: EdgeInsets.zero,
                child: UserAccountsDrawerHeader(
                  accountName: Text("AAB Menu"),
                  accountEmail: Text("aab.kz@gmail.com"),
                  currentAccountPicture: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home),
                title: Text('Home'),
                onTap: () {
                  Navigator.of(context).pop(); // just close drawer
                },
              ),
              ListTile(
                leading: Icon(Icons.price_check),
                title: Text('Stock and Price'),
                onTap: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // First tab content (Proteins)
            Stack(
              children: [
                Opacity(
                  opacity: 0.2,
                  child: Image.asset(
                    'assets/images/1.jpg',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                ListView(
                  padding: EdgeInsets.all(16),
                  children: [
                    ListTile(
                      title: Text('Whey Protein 1kg >> 8pcs'),
                      leading: Icon(Icons.fitness_center),
                    ),
                    ListTile(
                      title: Text('Creatine 300g >> 8pcs'),
                      leading: Icon(Icons.fitness_center),
                    ),
                    Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                      color: Colors.blue,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const ListTile(
                            leading: Icon(Icons.fitness_center, size: 60),
                            title: Text(
                              "BioTechUSA",
                              style: TextStyle(fontSize: 30),
                            ),
                            subtitle: Text(
                              "The Best Proteins in KZ",
                              style: TextStyle(fontSize: 16),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            // Second tab content (Price grid)
            GridView.extent(
              primary: false,
              padding: const EdgeInsets.all(16),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              maxCrossAxisExtent: 200.0,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('Whey Protein\n27.900₸', style: TextStyle(fontSize: 18)),
                  color: Colors.blue,
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('Creatine\n14.900₸', style: TextStyle(fontSize: 18)),
                  color: Colors.green,
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('BCAA\n12.900₸', style: TextStyle(fontSize: 18)),
                  color: Colors.orange,
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('IsoLate\n16.900₸', style: TextStyle(fontSize: 18)),
                  color: Colors.purple,
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: const Text('Gainer\n12.900₸', style: TextStyle(fontSize: 18)),
                  color: const Color.fromARGB(255, 5, 126, 25),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Registration Screen ----------------
class RegistrationScreen extends StatefulWidget {
  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fioController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _trainingMonthsController = TextEditingController();

  String _goal = 'gain';
  bool _saving = false;

  @override
  void dispose() {
    _fioController.dispose();
    _phoneController.dispose();
    _cityController.dispose();
    _trainingMonthsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    final fio = _fioController.text.trim();
    final phone = _phoneController.text.trim();
    final city = _cityController.text.trim();
    final trainingMonths = _trainingMonthsController.text.trim();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('reg_fio', fio);
    await prefs.setString('reg_phone', phone);
    await prefs.setString('reg_city', city);
    await prefs.setString('reg_training_months', trainingMonths);
    await prefs.setString('reg_goal', _goal);

    setState(() => _saving = false);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => RecommendationScreen(fio: fio, phone: phone, city: city, trainingMonths: trainingMonths, goal: _goal)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Registration'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(children: [
              TextFormField(
                controller: _fioController,
                decoration: InputDecoration(labelText: 'Full name (ФИО)', border: OutlineInputBorder()),
                validator: (v) => v == null || v.trim().isEmpty ? 'Please enter your full name' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(labelText: 'Phone number', border: OutlineInputBorder()),
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Please enter phone number';
                  if (v.trim().length < 6) return 'Phone looks too short';
                  return null;
                },
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _cityController,
                decoration: InputDecoration(labelText: 'City', border: OutlineInputBorder()),
                validator: (v) => v == null || v.trim().isEmpty ? 'Please enter your city' : null,
              ),
              SizedBox(height: 12),
              TextFormField(
                controller: _trainingMonthsController,
                decoration: InputDecoration(labelText: 'How many months you train?', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Please provide number of months';
                  final n = int.tryParse(v.trim());
                  if (n == null || n < 0) return 'Enter valid number';
                  return null;
                },
              ),
              SizedBox(height: 12),

              // Goal radios
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Goal:', style: TextStyle(fontWeight: FontWeight.bold)),
                RadioListTile<String>(value: 'gain', groupValue: _goal, title: Text('Gain mass'), onChanged: (v) => setState(() => _goal = v!)),
                RadioListTile<String>(value: 'lose', groupValue: _goal, title: Text('Lose weight'), onChanged: (v) => setState(() => _goal = v!)),
                RadioListTile<String>(value: 'maintain', groupValue: _goal, title: Text('Maintain weight'), onChanged: (v) => setState(() => _goal = v!)),
              ]),

              SizedBox(height: 16),
              _saving ? CircularProgressIndicator() : ElevatedButton(onPressed: _submit, style: ElevatedButton.styleFrom(fixedSize: Size(200, 48)), child: Text('Submit')),
              SizedBox(height: 8),
              TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
            ]),
          ),
        ),
      ),
    );
  }
}

// ---------------- Recommendation Screen (improved) ----------------
class RecommendationScreen extends StatelessWidget {
  final String fio;
  final String phone;
  final String city;
  final String trainingMonths;
  final String goal;

  RecommendationScreen({
    required this.fio,
    required this.phone,
    required this.city,
    required this.trainingMonths,
    required this.goal,
  });

  final Map<String, List<Map<String, String>>> _productsByGoal = {
    'gain': [
      {'title': 'Mass Gainer', 'desc': 'Высококалорийная смесь для набора мышечной массы.', 'price': '₸ 14,000'},
      {'title': 'Whey Protein', 'desc': 'Сывороточный протеин для роста мышц и восстановления.', 'price': '₸ 9,000'},
      {'title': 'Creatine Monohydrate', 'desc': 'Увеличивает силу и выносливость.', 'price': '₸ 3,000'},
      {'title': 'Multivitamin', 'desc': 'Помогает закрыть дневную норму витаминов.', 'price': '₸ 2,500'},
    ],
    'lose': [
      {'title': 'Whey Protein Low-Calorie', 'desc': 'Белок с низкой калорийностью — помогает сохранить мышцы.', 'price': '₸ 8,000'},
      {'title': 'BCAA / EAA', 'desc': 'Аминокислоты для восстановления.', 'price': '₸ 3,500'},
      {'title': 'Green Tea Extract', 'desc': 'Натуральная поддержка метаболизма.', 'price': '₸ 1,800'},
      {'title': 'L-Carnitine', 'desc': 'Помогает транспортировать жирные кислоты.', 'price': '₸ 2,000'},
    ],
    'maintain': [
      {'title': 'Protein Blend', 'desc': 'Сбалансированный белок для поддержки мышечной массы.', 'price': '₸ 7,500'},
      {'title': 'Casein Protein', 'desc': 'Медленно усваиваемый белок — идеально на ночь.', 'price': '₸ 6,000'},
      {'title': 'Omega-3', 'desc': 'Поддержка сердца, глаз и суставов.', 'price': '₸ 2,200'},
      {'title': 'Multivitamin', 'desc': 'Полный комплекс витаминов и минералов.', 'price': '₸ 2,500'},
    ],
  };

  // open WhatsApp with message
  Future<void> _openWhatsApp(BuildContext context, String message) async {
    final phone = '87752970000'; // твой номер, без +
    final uri = Uri.parse("https://wa.me/$phone?text=${Uri.encodeFull(message)}");

    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not open WhatsApp')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error opening WhatsApp: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _productsByGoal[goal] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text('Recommended Products')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Hello, $fio!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text('Phone: $phone'),
          Text('City: $city'),
          Text('Training months: $trainingMonths'),
          Text('Goal: ${goal == 'gain' ? 'Gain mass' : goal == 'lose' ? 'Lose weight' : 'Maintain weight'}'),
          SizedBox(height: 12),
          Text('Recommended products:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),

          Expanded(
            child: list.isEmpty
                ? Center(child: Text('No recommendations found'))
                : ListView.separated(
                    itemCount: list.length,
                    separatorBuilder: (_, __) => SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = list[index];
                      final title = item['title'] ?? '';
                      final price = item['price'] ?? '';
                      final desc = item['desc'] ?? '';

                      return Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                          child: Row(children: [
                            CircleAvatar(radius: 28, child: Text('${index + 1}')),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                SizedBox(height: 6),
                                Text(desc, maxLines: 2, overflow: TextOverflow.ellipsis),
                                SizedBox(height: 6),
                                Text(price, style: TextStyle(fontWeight: FontWeight.bold)),
                              ]),
                            ),
                            SizedBox(width: 8),
                            Column(children: [
                              ElevatedButton(
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: Text(title),
                                      content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                                        Text(desc),
                                        SizedBox(height: 8),
                                        Text('Price: $price'),
                                        SizedBox(height: 8),
                                        Text('Recommended usage: 1-2 servings per day (пример)'),
                                      ]),
                                      actions: [
                                        TextButton(onPressed: () => Navigator.pop(context), child: Text('Close')),
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            final msg = "Hello! My name is $fio.\nI want to order: $title\nPrice: $price\nGoal: $goal\nCity: $city\nPhone: $phone";
                                            _openWhatsApp(context, msg);
                                          },
                                          child: Text('Take it'),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                child: Text('Details'),
                              ),
                              SizedBox(height: 6),
                              OutlinedButton(
                                onPressed: () {
                                  final msg = "Hello! My name is $fio.\nI want to order: $title\nPrice: $price\nGoal: $goal\nCity: $city\nPhone: $phone";
                                  _openWhatsApp(context, msg);
                                },
                                child: Text('Order'),
                              ),
                            ]),
                          ]),
                        ),
                      );
                    },
                  ),
          ),

          SizedBox(height: 8),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: Text('Back to Home'),
            ),
            TextButton(
              onPressed: () {
                final msg = "Hello! My name is $fio.\nI want to ask about recommended products.\nGoal: $goal\nCity: $city\nPhone: $phone";
                _openWhatsApp(context, msg);
              },
              child: Text('Contact via WhatsApp'),
            ),
          ]),
        ]),
      ),
    );
  }
}
