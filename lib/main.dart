import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  String firstNum = '';
  String secondNum = '';
  String op = '';
  bool newNumber = true;

  void buttonPressed(String buttonText){
    setState(() {
      if(buttonText == 'C' || buttonText == 'AC') {
        display='0';
        firstNum = '';
        secondNum = '';
        op = '';
        newNumber = true;
      } 
      else if (buttonText == '+/-') {
        // toggle positive negative
        if(display != '0' && display != 'Error') {
          if(display.startsWith('-')) {
            display = display.substring(1);
          } else {
            display = '-' + display;
          }
        }
      } else if(buttonText == '+' || buttonText == '-' || buttonText == '*' || buttonText == '/'){
        if (firstNum == '') {
          firstNum = display;
          op = buttonText;
          newNumber = true;
        } else {
          calculateResult();
          firstNum = display;
          op = buttonText;
          newNumber = true;
        }
      } else if (buttonText == '=') {
        calculateResult();
      } else {
        // number button
        if (newNumber) {
          display = buttonText;
          newNumber = false;
        } else {
          if(display == '0'){
            display = buttonText;
          } else {
            display = display + buttonText;
          }
        }
      }
    });
  }

  void calculateResult(){
    if(firstNum == '' || op == '') {
      display = 'Error';
      return;
    }

    secondNum = display;
    double n1 = double.parse(firstNum);
    double n2 = double.parse(secondNum);
    double result = 0;

    if (op == '+') {
      result = n1 + n2;
    } else if(op == '-') {
      result = n1 - n2;
    } else if (op == '*') {
      result = n1 * n2;
    } else if(op == '/') {
      if(n2 == 0) {
        display = 'Error';
        firstNum = '';
        secondNum = '';
        op = '';
        newNumber = true;
        return;
      }
      result = n1 / n2;
    }

    if(result == result.toInt()) {
      display = result.toInt().toString();
    } else {
      display = result.toString();
    }

    firstNum = '';
    secondNum = '';
    op = '';
    newNumber = true;
  }

  Widget makeButton(String text, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: EdgeInsets.all(24),
          ),
          onPressed: (){
            buttonPressed(text);
          },
          child: Text(
            text,
            style: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculator'),
      ),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(24),
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ),
          Divider(),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      makeButton('7', Colors.grey),
                      makeButton('8', Colors.grey),
                      makeButton('9', Colors.grey),
                      makeButton('/', Colors.orange),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      makeButton('4', Colors.grey),
                      makeButton('5', Colors.grey),
                      makeButton('6', Colors.grey),
                      makeButton('*', Colors.orange),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      makeButton('1', Colors.grey),
                      makeButton('2', Colors.grey),
                      makeButton('3', Colors.grey),
                      makeButton('-', Colors.orange),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      makeButton('0', Colors.grey),
                      makeButton('AC', Colors.red),
                      makeButton('+/-', Colors.blueGrey),
                      makeButton('+', Colors.orange),
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      makeButton('=', Colors.green),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}