import 'dart:math' as math;

import 'package:calculator_ui/calculator_button.dart';
import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  static const String routename = "calculator";

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String resulttext = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Calculator",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.only(right: 8),
              alignment: Alignment.centerRight,
              child: Text(
                resulttext,
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
            ),
          ),
                    Expanded(
            child: Row(
              children: [
                calculatorbutton(text: "c", onPressed: clear),
                calculatorbutton(text: "⌫", onPressed: backSpace),
                calculatorbutton(text: "^2", onPressed: square),
                calculatorbutton(text: "√", onPressed: squareRoot),
              ],
            ),
          ),
                    Expanded(
            child: Row(
              children: [
                calculatorbutton(text: "c", onPressed: clear),
                calculatorbutton(text: "⌫", onPressed: backSpace),
                calculatorbutton(text: "^2", onPressed: square),
                calculatorbutton(text: "√", onPressed: squareRoot),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                calculatorbutton(text: "7", onPressed: ondigitclicked),
                calculatorbutton(text: "8", onPressed: ondigitclicked),
                calculatorbutton(text: "9", onPressed: ondigitclicked),
                calculatorbutton(text: "*", onPressed: onopertatorclicked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                calculatorbutton(text: "4", onPressed: ondigitclicked),
                calculatorbutton(text: "5", onPressed: ondigitclicked),
                calculatorbutton(text: "6", onPressed: ondigitclicked),
                calculatorbutton(text: "/", onPressed: onopertatorclicked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                calculatorbutton(text: "1", onPressed: ondigitclicked),
                calculatorbutton(text: "2", onPressed: ondigitclicked),
                calculatorbutton(text: "3", onPressed: ondigitclicked),
                calculatorbutton(text: "+", onPressed: onopertatorclicked),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                /*we call function onPressed here as ondigitclicked that take parameter of data type string called
                digit so this parameter (digit) will take the value of the text that onPressed function take as a
                as a parameter in the calculatorbutton class
                */
                calculatorbutton(text: "0", onPressed: ondigitclicked),
                calculatorbutton(text: ".", onPressed: dot),
                calculatorbutton(text: "=", onPressed: equal),
                calculatorbutton(text: "-", onPressed: onopertatorclicked),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String savednum = '';
  String savedoperator = '';

  void ondigitclicked(String digit) {
    if (resulttext.length >= 15) return;
    resulttext += digit;
    setState(() {});
  }

  void onopertatorclicked(String operator) {
    if (resulttext.isEmpty) return;
    if (savednum.isEmpty) {
      savednum = resulttext;
      savedoperator = operator;
    } else {
      calculate(savednum, savedoperator, resulttext);
      savedoperator = operator;
      savednum = resulttext;
    }
    resulttext = '';
    setState(() {});
  }

  void calculate(String lhs, String operator, String rhs) {
    double num1 = double.parse(lhs);
    double num2 = double.parse(rhs);
    double res = 0;
    switch (operator) {
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case '*':
        res = num1 * num2;
        break;
      case '/':
        res = num1 / num2;
        break;
    }
    resulttext = res.toString();
  }

  void equal(String _) {
    if (savednum.isEmpty || resulttext.isEmpty) return;
    calculate(savednum, savedoperator, resulttext);
    savednum = '';
    savedoperator = '';
    setState(() {});
  }

  void dot(String _) {
    if (resulttext.contains('.')) return;
    resulttext += '.';
    setState(() {});
  }

  void clear(String _) {
    resulttext = '';
    savednum = '';
    savedoperator = '';
    setState(() {});
  }

  void backSpace(String x) {
    if (resulttext.isNotEmpty) {
      resulttext = resulttext.substring(0, resulttext.length - 1);
    }
    setState(() {});
  }

  void square(String _) {
    if (resulttext.isEmpty) return;
    double num = double.parse(resulttext);
    resulttext = (num * num).toString();
    setState(() {});
  }

  void squareRoot(String _) {
    if (resulttext.isEmpty) return;
    double num = double.parse(resulttext);
    resulttext = (math.sqrt(num)).toStringAsFixed(4);
    setState(() {});
  }
}
