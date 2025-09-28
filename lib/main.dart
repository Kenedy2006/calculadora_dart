import 'package:flutter/material.dart';


void main() {
  runApp(CalculatorApp());
}


class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CalculatorScreen(),
    );
  }
}



class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '0';

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        _expression = '';
        _result = '0';
      } else if (buttonText == '=') {
        _calculateResult();
      } else {
        if (_result != '0' && _expression.isEmpty) {
          _expression = _result;
        }
        _expression += buttonText == 'x' ? '*' : buttonText;
      }
    });
  }

  void _calculateResult() {
    try {
      String exp = _expression.replaceAll('x', '*');
      exp = exp.replaceAll('÷', '/');
      // Solo permite números y operadores básicos
      _result = _evaluateExpression(exp);
    } catch (e) {
      _result = 'Error';
    }
    _expression = '';
  }

  String _evaluateExpression(String exp) {
    // Evaluación simple usando la función de Dart
    // Solo para operaciones básicas
    // ¡No usar en producción!
    exp = exp.replaceAll('--', '+');
    double res = 0.0;
    try {
      res = _parseAndEval(exp);
      if (res % 1 == 0) {
        return res.toInt().toString();
      }
      return res.toString();
    } catch (e) {
      return 'Error';
    }
  }

  double _parseAndEval(String exp) {
    // Solo suma, resta, multiplicación y división
    // Ejemplo: 2+3*4/2
    // Usamos la función de Dart para evaluar
    // Si quieres algo más seguro, usa un paquete
    // Aquí solo para demo
    exp = exp.replaceAll(' ', '');
    // Usamos la función de Dart: "double.parse" no evalúa expresiones, así que usamos "Expression" de "math_expressions" si quieres algo más robusto
    // Aquí solo para demo, usamos "eval" de Dart (no existe), así que implementamos algo simple
    // Si quieres algo más robusto, instala "math_expressions"
    // Aquí solo soporta +, -, *, /
    List<String> tokens = _tokenize(exp);
    return _compute(tokens);
  }

  List<String> _tokenize(String exp) {
    final regex = RegExp(r'([+\-*/])');
    return exp.splitMapJoin(regex,
      onMatch: (m) => ' ${m.group(0)} ',
      onNonMatch: (n) => n).split(' ').where((t) => t.isNotEmpty).toList();
  }

  double _compute(List<String> tokens) {
    // Primero multiplicación y división
    List<String> temp = [];
    int i = 0;
    while (i < tokens.length) {
      if (tokens[i] == '*' || tokens[i] == '/') {
        double prev = double.parse(temp.removeLast());
        double next = double.parse(tokens[i + 1]);
        double res = tokens[i] == '*' ? prev * next : prev / next;
        temp.add(res.toString());
        i += 2;
      } else {
        temp.add(tokens[i]);
        i++;
      }
    }
    // Luego suma y resta
    double result = double.parse(temp[0]);
    i = 1;
    while (i < temp.length) {
      if (temp[i] == '+') {
        result += double.parse(temp[i + 1]);
      } else if (temp[i] == '-') {
        result -= double.parse(temp[i + 1]);
      }
      i += 2;
    }
    return result;
  }

  Widget _buildButton(String buttonText) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () {
            _onButtonPressed(buttonText);
          },
          child: Text(
            buttonText,
            style: TextStyle(fontSize: 24.0),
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
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Expanded(
            child: Container(
              padding: EdgeInsets.all(16.0),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _expression.isEmpty ? '' : _expression,
                    style: TextStyle(fontSize: 24.0, color: Colors.grey),
                  ),
                  Text(
                    _result,
                    style: TextStyle(fontSize: 48.0, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _buildButton('7'),
              _buildButton('8'),
              _buildButton('9'),
              _buildButton('/'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _buildButton('4'),
              _buildButton('5'),
              _buildButton('6'),
              _buildButton('x'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _buildButton('1'),
              _buildButton('2'),
              _buildButton('3'),
              _buildButton('-'),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              _buildButton('C'),
              _buildButton('0'),
              _buildButton('='),
              _buildButton('+'),
            ],
          ),
        ],
      ),
    );
  }
}