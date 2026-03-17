import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class PointerEventPage extends StatefulWidget {
  @override
  _PointerEventPageState createState() => _PointerEventPageState();
}

class _PointerEventPageState extends State<PointerEventPage> {
  String position = "Touch anywhere";

  void updatePosition(PointerEvent details) {
    setState(() {
      position = "x: ${details.position.dx.toStringAsFixed(1)}, "
          "y: ${details.position.dy.toStringAsFixed(1)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pointer Event")),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text(AppConstants.studentId),
          Expanded(
            child: Listener(
              onPointerDown: updatePosition,
              child: Container(
                width: double.infinity,
                color: Colors.grey[300],
                child: Center(
                  child: Text(
                    position,
                    style: TextStyle(fontSize: 22),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}