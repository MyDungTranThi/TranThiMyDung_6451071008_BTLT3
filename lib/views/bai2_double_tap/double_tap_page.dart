import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class DoubleTapPage extends StatefulWidget {
  @override
  _DoubleTapPageState createState() => _DoubleTapPageState();
}

class _DoubleTapPageState extends State<DoubleTapPage> {
  Color boxColor = Colors.blue;

  void changeColor() {
    setState(() {
      boxColor = boxColor == Colors.blue ? Colors.red : Colors.blue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Double Tap Color")),
      body: Center(
        child: GestureDetector(
          onDoubleTap: changeColor,
          child: Container(
            width: 200,
            height: 200,
            color: boxColor,
            child: Center(
              child: Text(
                AppConstants.studentId,
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}