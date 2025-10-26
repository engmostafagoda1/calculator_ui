import 'package:calculator_ui/calculator_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(calculatorapp());
}

class calculatorapp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        CalculatorScreen.routename: (context) => CalculatorScreen(),
      },
      initialRoute: CalculatorScreen.routename,
    );
  }
}
