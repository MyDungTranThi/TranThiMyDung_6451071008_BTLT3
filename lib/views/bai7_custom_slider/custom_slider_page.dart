import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class CustomSliderPage extends StatefulWidget {
  @override
  _CustomSliderPageState createState() => _CustomSliderPageState();
}

class _CustomSliderPageState extends State<CustomSliderPage> {
  double pos = 0;
  double max = 300;

  @override
  Widget build(BuildContext context) {
    double value = (pos / max) * 100;

    return Scaffold(
      appBar: AppBar(title: Text("Custom Slider")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Value: ${value.toInt()}"),
            SizedBox(height: 20),
            Stack(
              children: [
                Container(width: max, height: 6, color: Colors.grey),
                Container(width: pos, height: 6, color: Colors.blue),
                Positioned(
                  left: pos,
                  top: -7,
                  child: GestureDetector(
                    onPanUpdate: (d) {
                      setState(() {
                        pos += d.delta.dx;
                        if (pos < 0) pos = 0;
                        if (pos > max) pos = max;
                      });
                    },
                    child: CircleAvatar(radius: 10, backgroundColor: Colors.red),
                  ),
                )
              ],
            ),
            SizedBox(height: 20),
            Text(AppConstants.studentId)
          ],
        ),
      ),
    );
  }
}