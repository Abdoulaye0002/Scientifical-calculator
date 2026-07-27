import 'package:flutter/material.dart';
import 'package:kingdom/screens/utiles/calculator_engine.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  CalculatorEngine calculator = CalculatorEngine();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(child: 
          Container(
            alignment: Alignment.bottomRight,
            padding: const EdgeInsets.all(24),
              child: Text(
                calculator.display,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                ),
              ),
          ),
        
        ),
        Wrap(
          children: buildButtons(),
        ),
        ],
      )
    );
  }
  List<Widget> buildButtons() {
    List<String> buttons = [
      "7","8","9","÷",
      "4","5","6","×",
      "1","2","3","-",
      "0",".","=","+",
      "C", "⌫", "^", "(",
      ")", "√", "sin", "cos", 
      "tan", "log", "ln", "π"
    ];
    return buttons.map((text) {
      return Padding(
        padding: const EdgeInsets.only(right: 1.1, left: 1.1, top: 0.2, bottom: 8),
        child: SizedBox(
          width: 80,
          height: 80,
          child: ElevatedButton(
            onPressed: () => setState(() {
              calculator.onButtonPressed(text);
            }),
            child: Text(text, style: const TextStyle(fontSize: 30)),
          ),
        ),
      );
    }).toList();
  }
}