import 'package:flutter/material.dart';

class Calculatorhome extends StatefulWidget {
  const Calculatorhome({super.key});

  @override
  State<Calculatorhome> createState() => _CalculatorhomeState();
}

class _CalculatorhomeState extends State<Calculatorhome> {
  String _number = '';
  String result = '';
  final List<String> _buttons = [
    '7',
    '8',
    '9',
    '/',
    '4',
    '5',
    '6',
    '*',
    '1',
    '2',
    '3',
    '-',
    'C',
    '0',
    '=',
    '+',
  ];
  void onPressed(String value) {
    setState(() {
      if (value == 'C') {
        _number = '';
        result = '';
      } else if (value == '=') {
        result = evaluateExpression(_number);
      } else {
        _number += value;
        if ('+-*/'.contains(value)) {
          result = evaluateExpression(_number);
        }
      }
    });
  }

  String evaluateExpression(String expression) {
    try {
      List<String> tokens = _splitExpression(expression);
      double finalResult = double.parse(tokens[0]);

      for (int i = 1; i < tokens.length; i += 2) {
        String operator = tokens[i];
        double nextNumber = double.parse(tokens[i + 1]);

        switch (operator) {
          case '+':
            finalResult += nextNumber;
            break;
          case '-':
            finalResult -= nextNumber;
            break;
          case '*':
            finalResult *= nextNumber;
            break;
          case '/':
            if (nextNumber != 0) {
              finalResult /= nextNumber;
            } else {
              return 'Error';
            }
            break;
          default:
            return 'Error';
        }
      }
      return finalResult.toString();
    } catch (e) {
      return 'Error';
    }
  }

  List<String> _splitExpression(String expression) {
    List<String> tokens = [];
    String currentNum = '';

    for (int i = 0; i < expression.length; i++) {
      String char = expression[i];

      if ('0123456789.'.contains(char)) {
        currentNum += char;
      } else if ('+-*/'.contains(char)) {
        if (currentNum.isNotEmpty) {
          tokens.add(currentNum);
          currentNum = '';
        }
        tokens.add(char);
      }
    }
    if (currentNum.isNotEmpty) {
      tokens.add(currentNum);
    }
    return tokens;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Calculator", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _number,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    result,
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Divider(height: 28),
          Expanded(
            flex: 2,
            child: GridView.builder(
              itemCount: _buttons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio: 1.1,
              ),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    onPressed: () => onPressed(_buttons[index]),
                    child: Text(
                      _buttons[index],
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
