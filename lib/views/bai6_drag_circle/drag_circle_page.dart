import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class DragCirclePage extends StatefulWidget {
  @override
  _DragCirclePageState createState() => _DragCirclePageState();
}

class _DragCirclePageState extends State<DragCirclePage> {
  double x = 100, y = 200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Drag Circle")),
      body: Stack(
        children: [
          Positioned(
            left: x,
            top: y,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  x += details.delta.dx;
                  y += details.delta.dy;
                });
              },
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blue,
                child: Text(
                  AppConstants.studentId,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 10, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}