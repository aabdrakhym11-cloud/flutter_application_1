import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: Text('Stock and Price'), bottom: TabBar(tabs: [
          Tab(icon: Icon(Icons.medication), text: 'Proteins'),
          Tab(icon: Icon(Icons.currency_pound), text: 'Price'),
        ])),
        body: TabBarView(children: [
          // Proteins tab
          Stack(children: [
            Opacity(opacity: 0.2, child: Image.asset('assets/images/1.jpg', width: double.infinity, height: double.infinity, fit: BoxFit.cover)),
            ListView(padding: EdgeInsets.all(16), children: [
              ListTile(title: Text('Whey Protein 1kg >> 8pcs'), leading: Icon(Icons.fitness_center)),
              ListTile(title: Text('Creatine 300g >> 8pcs'), leading: Icon(Icons.fitness_center)),
              Card(color: Colors.blue, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)), child: ListTile(
                leading: Icon(Icons.fitness_center, size: 48), title: Text('BioTechUSA', style: TextStyle(fontSize: 22)), subtitle: Text('The Best Proteins in KZ'),
              )),
            ])
          ]),
          // Price tab
          GridView.extent(primary: false, padding: EdgeInsets.all(16), crossAxisSpacing: 10, mainAxisSpacing: 10, maxCrossAxisExtent: 200, children: [
            Container(padding: EdgeInsets.all(8), child: Text('Whey Protein\n27.900₸', style: TextStyle(fontSize: 18)), color: Colors.blue),
            Container(padding: EdgeInsets.all(8), child: Text('Creatine\n14.900₸', style: TextStyle(fontSize: 18)), color: Colors.green),
            Container(padding: EdgeInsets.all(8), child: Text('BCAA\n12.900₸', style: TextStyle(fontSize: 18)), color: Colors.orange),
            Container(padding: EdgeInsets.all(8), child: Text('IsoLate\n16.900₸', style: TextStyle(fontSize: 18)), color: Colors.purple),
            Container(padding: EdgeInsets.all(8), child: Text('Gainer\n12.900₸', style: TextStyle(fontSize: 18)), color: Color.fromARGB(255,5,126,25)),
          ]),
        ]),
      ),
    );
  }
}
