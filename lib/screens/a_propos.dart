import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 39, 39),
      appBar: AppBar(
        title: Text("A propos", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(162, 68, 137, 255),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Scientifical Calculator", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              "Calculatrice scientifique développée en Flutter/Dart. \nPar Abdoulaye TRAORE", // TODO: ta description
              style: TextStyle(color: Colors.white70),
            ),
            SizedBox(height: 24),
            Text("Code source", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SelectableText("github.com/Abdoulaye0002/Scientifical-calculator", style: TextStyle(color: Colors.blueAccent)),
            SizedBox(height: 16),
            Text("Contact / signaler un bug ou Suggestion", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SelectableText("aldeng38293@gmail.com", style: TextStyle(color: Colors.blueAccent)),
            SelectableText("+223 74 08 55 29", style: TextStyle(color: Colors.blueAccent)),
          ],
        ),
      ),
    );
  }
}