import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0";
  double firstNum = 0;
  String operation = "";

  void buttonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
        firstNum = 0;
        operation = "";
      } else if (value == "+" ||
          value == "-" ||
          value == "×" ||
          value == "÷") {
        firstNum = double.parse(display);
        operation = value;
        display = "0";
      } else if (value == "=") {
        double secondNum = double.parse(display);
        double result = 0;

        switch (operation) {
          case "+":
            result = firstNum + secondNum;
            break;
          case "-":
            result = firstNum - secondNum;
            break;
          case "×":
            result = firstNum * secondNum;
            break;
          case "÷":
            result = secondNum != 0
                ? firstNum / secondNum
                : 0;
            break;
        }

        display = result.toString();
      } else {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      }
    });
  }

  Widget calcButton(
    String text, {
    Color color = Colors.grey,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 64,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          Row(
            children: [
              calcButton("7"),
              calcButton("8"),
              calcButton("9"),
              calcButton("÷", color: Colors.orange),
            ],
          ),
          Row(
            children: [
              calcButton("4"),
              calcButton("5"),
              calcButton("6"),
              calcButton("×", color: Colors.orange),
            ],
          ),
          Row(
            children: [
              calcButton("1"),
              calcButton("2"),
              calcButton("3"),
              calcButton("-", color: Colors.orange),
            ],
          ),
          Row(
            children: [
              calcButton("C", color: Colors.red),
              calcButton("0"),
              calcButton("=",
                  color: Colors.green),
              calcButton("+", color: Colors.orange),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}