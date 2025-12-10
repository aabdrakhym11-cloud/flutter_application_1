import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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

  
  Future<void> openWhatsApp(BuildContext context, String message) async {
    final phoneNumber = "87752970000"; 
    final uri = Uri.parse("https://wa.me/$phoneNumber?text=${Uri.encodeFull(message)}");

    
    try {
      
      if (await canLaunchUrl(uri)) {
        
        final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (launched) return;
      }
    } catch (e) {
      
    }

   
    final urlString = uri.toString();
    try {
      if (await canLaunch(urlString)) {
        await launch(urlString);
        return;
      }
    } catch (e) {
      
    }

  
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not open WhatsApp. Please make sure WhatsApp is installed.')),
    );
  }

  List<Map<String, String>> getRecommendations() {
    if (goal == "gain") {
      return [
        {"title": "Mass Gainer", "desc": "Для набора массы", "price": "14900₸"},
        {"title": "Whey Protein", "desc": "Белок для роста мышц", "price": "27900₸"},
        {"title": "Creatine", "desc": "Для силы и выносливости", "price": "14900₸"},
      ];
    } else if (goal == "lose") {
      return [
        {"title": "Whey Low-Calorie", "desc": "Белок с низкой калорийностью", "price": "25900₸"},
        {"title": "BCAA", "desc": "Для восстановления при сушке", "price": "12900₸"},
        {"title": "L-Carnitine", "desc": "Ускоряет метаболизм", "price": "9900₸"},
      ];
    } else {
      return [
        {"title": "Protein Blend", "desc": "Поддержание формы", "price": "23900₸"},
        {"title": "Omega-3", "desc": "Для здоровья сердца", "price": "6900₸"},
        {"title": "Multivitamin", "desc": "Витамины на каждый день", "price": "5900₸"},
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = getRecommendations();

    return Scaffold(
      appBar: AppBar(title: Text("Your Recommendations")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Hello, $fio!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text("Phone: $phone"),
            Text("City: $city"),
            Text("Training months: $trainingMonths"),
            Text("Goal: $goal"),
            SizedBox(height: 16),

            Text("Recommended supplements:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, i) {
                  final item = list[i];
                  return Card(
                    elevation: 3,
                    child: ListTile(
                      title: Text(item["title"]!),
                      subtitle: Text("${item['desc']}\nPrice: ${item['price']}"),
                      isThreeLine: true,
                      trailing: ElevatedButton(
                        child: Text("Order"),
                        onPressed: () {
                          final msg =
                              "Hello! I want to order ${item['title']}.\n"
                              "My name: $fio\nPhone: $phone\nCity: $city\nGoal: $goal";
                          openWhatsApp(context, msg);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 10),
            Center(
              child: OutlinedButton(
                onPressed: () {
                  final msg = "Hello! I want a consultation.\nName: $fio\nPhone: $phone\nCity: $city\nGoal: $goal";
                  openWhatsApp(context, msg);
                },
                child: Text("Contact me via WhatsApp"),
              ),
            )
          ],
        ),
      ),
    );
  }
}

