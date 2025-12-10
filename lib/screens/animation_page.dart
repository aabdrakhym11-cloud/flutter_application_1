import 'package:flutter/material.dart';

class AnimationPage extends StatefulWidget {
  @override State<AnimationPage> createState() => _AnimationPageState();
}
class _AnimationPageState extends State<AnimationPage> {
  double size = 100;
  Color color = Colors.blue;
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Animation Demo')),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          AnimatedContainer(duration: Duration(milliseconds: 600), width: size, height: size, color: color, curve: Curves.easeInOut),
          SizedBox(height: 16),
          ElevatedButton(onPressed: () {
            setState(() {
              size = (size == 100) ? 180 : 100;
              color = (color == Colors.blue) ? Colors.green : Colors.blue;
            });
          }, child: Text('Animate')),
        ]),
      ),
    );
  }
}
