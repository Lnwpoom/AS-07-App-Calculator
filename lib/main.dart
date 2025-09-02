import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Calculator', style: TextStyle(color: Colors.white)),
        ),
        body: Calculator(),
      ),
    );
  }
}

class Calculator extends StatefulWidget {
  @override
  _CalculatorState createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String _output = "0";
  String _currentNumber = "";
  String _operation = "";
  double _num1 = 0;
  double _num2 = 0;

  void buttonPressed(String buttonText) {
    if (buttonText == "C") {
      _output = "0";
      _currentNumber = "";
      _operation = "";
      _num1 = 0;
      _num2 = 0;
    } else if (buttonText == "DEL") {
      if (_currentNumber.isNotEmpty) {
        _currentNumber = _currentNumber.substring(0, _currentNumber.length - 1);
        _output = _currentNumber.isEmpty ? "0" : _currentNumber;
      }
    } else if (buttonText == "+" ||
        buttonText == "-" ||
        buttonText == "x" ||
        buttonText == "/") {
      if (_currentNumber.isNotEmpty) {
        _num1 = double.parse(_currentNumber);
        _operation = buttonText;
        _currentNumber = "";
      }
    } else if (buttonText == "=") {
      if (_currentNumber.isNotEmpty && _operation.isNotEmpty) {
        _num2 = double.parse(_currentNumber);
        switch (_operation) {
          case "+":
            _output = (_num1 + _num2).toString();
            break;
          case "-":
            _output = (_num1 - _num2).toString();
            break;
          case "x":
            _output = (_num1 * _num2).toString();
            break;
          case "/":
            _output = _num2 != 0 ? (_num1 / _num2).toString() : "Error";
            break;
        }
        _currentNumber = _output;
        _operation = "";
      }
    } else if (buttonText == "%") {
      if (_currentNumber.isNotEmpty) {
        _output = (double.parse(_currentNumber) / 100).toString();
        _currentNumber = _output;
      }
    } else if (buttonText == ".") {
      if (!_currentNumber.contains(".")) {
        _currentNumber += buttonText;
        _output = _currentNumber.isEmpty ? "0" : _currentNumber;
      }
    } else if (buttonText == "00" || buttonText == "0") {
      _currentNumber += buttonText;
      _output = _currentNumber.isEmpty ? "0" : _currentNumber;
    } else {
      _currentNumber += buttonText;
      _output = _currentNumber.isEmpty ? "0" : _currentNumber;
    }

    setState(() {});
  }

  Widget _buildButton(String label) {
    Color buttonColor = label == "C" || label == "DEL"
        ? Colors.redAccent
        : label == "="
        ? Colors.green
        : label == "+" ||
              label == "-" ||
              label == "x" ||
              label == "/" ||
              label == "%"
        ? Colors.orange
        : Colors.grey[800]!;
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(5.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor:
                buttonColor, // เปลี่ยนจาก primary เป็น backgroundColor
            foregroundColor:
                Colors.white, // เปลี่ยนจาก onPrimary เป็น foregroundColor
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: EdgeInsets.symmetric(vertical: 20),
          ),
          onPressed: () => buttonPressed(label),
          child: Text(
            label,
            style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue[900]!, Colors.blue[500]!],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      padding: EdgeInsets.all(10.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Display area
          Container(
            margin: EdgeInsets.only(bottom: 20.0),
            padding: EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              _output,
              style: TextStyle(
                fontSize: 40.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          // Row 1: C, %, DEL, /
          Row(
            children: [
              _buildButton("C"),
              _buildButton("%"),
              _buildButton("DEL"),
              _buildButton("/"),
            ],
          ),
          // Row 2: 7, 8, 9, x
          Row(
            children: [
              _buildButton("7"),
              _buildButton("8"),
              _buildButton("9"),
              _buildButton("x"),
            ],
          ),
          // Row 3: 4, 5, 6, -
          Row(
            children: [
              _buildButton("4"),
              _buildButton("5"),
              _buildButton("6"),
              _buildButton("-"),
            ],
          ),
          // Row 4: 1, 2, 3, +
          Row(
            children: [
              _buildButton("1"),
              _buildButton("2"),
              _buildButton("3"),
              _buildButton("+"),
            ],
          ),
          // Row 5: 00, 0, ., =
          Row(
            children: [
              _buildButton("00"),
              _buildButton("0"),
              _buildButton("."),
              _buildButton("="),
            ],
          ),
        ],
      ),
    );
  }
}
