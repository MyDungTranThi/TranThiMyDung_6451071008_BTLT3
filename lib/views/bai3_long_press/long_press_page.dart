import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class LongPressPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Long Press Demo")),
      body: Center(
        child: GestureDetector(
          onLongPress: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Long press detected")),
            );
          },
          child: Card(
            elevation: 6,
            child: Padding(
              padding: EdgeInsets.all(30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Press and hold me"),
                  SizedBox(height: 10),
                  Text(AppConstants.studentId),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}