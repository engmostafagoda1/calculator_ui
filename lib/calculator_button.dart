import 'package:flutter/material.dart';

class calculatorbutton extends StatelessWidget {
String text;
void Function(String) onPressed;
/*
here we made argument data type String called text and function return void (don't know what will return) called
onPressed take parameter with data type String
*/
calculatorbutton({required this.text,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: double.infinity,
        margin: EdgeInsets.all(1),
        child: ElevatedButton(
          //here we call function and the argument was text like 1,2,.,0
            onPressed: (){onPressed(text);},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(),
              ),
              child: Text(
                text,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w600
                ),
              ),
          ),
      ),
    );
  }
}
