import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class TapCounterPage extends StatefulWidget {
  @override
  _TapCounterPageState createState() => _TapCounterPageState();
}

class _TapCounterPageState extends State<TapCounterPage> {
  int count = 0;

  void increase() {
    setState(() {
      count++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tap Counter")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Tap count: $count", style: TextStyle(fontSize: 24)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: increase,
              child: Text("Tap Here"),
            ),
            SizedBox(height: 20),
            Text(AppConstants.studentId),
          ],
        ),
      ),
    );
  }
}