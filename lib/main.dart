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
      title: 'Purple Calculator',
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
  String display = '0';

  double firstNumber = 0;
  String operation = '';

  void buttonPressed(String value) {
    setState(() {
      if (value == 'AC') {
        display = '0';
        firstNumber = 0;
        operation = '';
      } else if (value == '⌫') {
        if (display.length > 1) {
          display = display.substring(0, display.length - 1);
        } else {
          display = '0';
        }
      } else if (value == '+' ||
          value == '-' ||
          value == '×' ||
          value == '÷') {
        firstNumber = double.parse(display);
        operation = value;
        display = '0';
      } else if (value == '=') {
        double secondNumber = double.parse(display);
        double result = 0;

        switch (operation) {
          case '+':
            result = firstNumber + secondNumber;
            break;
          case '-':
            result = firstNumber - secondNumber;
            break;
          case '×':
            result = firstNumber * secondNumber;
            break;
          case '÷':
            if (secondNumber != 0) {
              result = firstNumber / secondNumber;
            }
            break;
        }

        if (result == result.toInt()) {
          display = result.toInt().toString();
        } else {
          display = result.toString();
        }
      } else if (value == '%') {
        double number = double.parse(display);
        display = (number / 100).toString();
      } else if (value == '.') {
        if (!display.contains('.')) {
          display += '.';
        }
      } else {
        if (display == '0') {
          display = value;
        } else {
          display += value;
        }
      }
    });
  }

  Widget calculatorButton(
    String text, {
    required Color color,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          height: 82,
          child: ElevatedButton(
            onPressed: () => buttonPressed(text),
            style: ElevatedButton.styleFrom(
              backgroundColor: color,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
            ),
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF0D0D0D);
    const buttonColor = Color(0xFF222222);
    const purple = Color(0xFF8B5CF6);
    const darkPurple = Color(0xFF7C3AED);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Calculator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 30,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  reverse: true,
                  child: Text(
                    display,
                    style: const TextStyle(
                      fontSize: 72,
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),

            Row(
              children: [
                calculatorButton(
                  'AC',
                  color: buttonColor,
                ),
                calculatorButton(
                  '⌫',
                  color: buttonColor,
                ),
                calculatorButton(
                  '%',
                  color: buttonColor,
                ),
                calculatorButton(
                  '÷',
                  color: purple,
                ),
              ],
            ),

            Row(
              children: [
                calculatorButton('7', color: buttonColor),
                calculatorButton('8', color: buttonColor),
                calculatorButton('9', color: buttonColor),
                calculatorButton('×', color: purple),
              ],
            ),

            Row(
              children: [
                calculatorButton('4', color: buttonColor),
                calculatorButton('5', color: buttonColor),
                calculatorButton('6', color: buttonColor),
                calculatorButton('-', color: purple),
              ],
            ),

            Row(
              children: [
                calculatorButton('1', color: buttonColor),
                calculatorButton('2', color: buttonColor),
                calculatorButton('3', color: buttonColor),
                calculatorButton('+', color: purple),
              ],
            ),

            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: SizedBox(
                      height: 82,
                      child: ElevatedButton(
                        onPressed: () => buttonPressed('0'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: buttonColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(22),
                          ),
                        ),
                        child: const Text(
                          '0',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                calculatorButton('.', color: buttonColor),
                calculatorButton('=', color: darkPurple),
              ],
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}