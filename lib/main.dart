import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _display = "0";
  String _firstOperand = "";
  String _operator = "";
  String _secondOperand = "";

  void _onNumberPress(String number) {
    setState(() {
      if (_operator.isEmpty) {
        _firstOperand += number;
        _display = _firstOperand;
      } else {
        _secondOperand += number;
        _display = _secondOperand;
      }
    });
  }

  void _onOperatorPress(String operator) {
    setState(() {
      if (_firstOperand.isNotEmpty) {
        _operator = operator;
      }
    });
  }

  void _onClear() {
    setState(() {
      _display = "0";
      _firstOperand = "";
      _operator = "";
      _secondOperand = "";
    });
  }

  void _onEquals() {
    double num1 = double.tryParse(_firstOperand) ?? 0;
    double num2 = double.tryParse(_secondOperand) ?? 0;
    double result = 0;

    switch (_operator) {
      case "+":
        result = num1 + num2;
        break;
      case "-":
        result = num1 - num2;
        break;
      case "×":
        result = num1 * num2;
        break;
      case "÷":
        if (num2 != 0) {
          result = num1 / num2;
        } else {
          _display = "Error";
          setState(() {});
          return;
        }
        break;
    }

    setState(() {
      _display = result.toString();
      _firstOperand = result.toString();
      _operator = "";
      _secondOperand = "";
    });
  }

  Widget _buildButton(String text, {Color? color, Function()? onPressed}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20),
            backgroundColor: color ?? Colors.grey[300],
            foregroundColor: Colors.black,
          ),
          onPressed: onPressed,
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                _display,
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Row(
            children: [
              _buildButton("7", onPressed: () => _onNumberPress("7")),
              _buildButton("8", onPressed: () => _onNumberPress("8")),
              _buildButton("9", onPressed: () => _onNumberPress("9")),
              _buildButton("÷", color: Colors.orange, onPressed: () => _onOperatorPress("÷")),
            ],
          ),
          Row(
            children: [
              _buildButton("4", onPressed: () => _onNumberPress("4")),
              _buildButton("5", onPressed: () => _onNumberPress("5")),
              _buildButton("6", onPressed: () => _onNumberPress("6")),
              _buildButton("×", color: Colors.orange, onPressed: () => _onOperatorPress("×")),
            ],
          ),
          Row(
            children: [
              _buildButton("1", onPressed: () => _onNumberPress("1")),
              _buildButton("2", onPressed: () => _onNumberPress("2")),
              _buildButton("3", onPressed: () => _onNumberPress("3")),
              _buildButton("-", color: Colors.orange, onPressed: () => _onOperatorPress("-")),
            ],
          ),
          Row(
            children: [
              _buildButton("C", color: Colors.red, onPressed: _onClear),
              _buildButton("0", onPressed: () => _onNumberPress("0")),
              _buildButton("=", color: Colors.green, onPressed: _onEquals),
              _buildButton("+", color: Colors.orange, onPressed: () => _onOperatorPress("+")),
            ],
          ),
        ],
      ),
    );
  }
}

