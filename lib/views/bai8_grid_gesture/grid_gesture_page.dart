import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class GridGesturePage extends StatefulWidget {
  @override
  _GridGesturePageState createState() => _GridGesturePageState();
}

class _GridGesturePageState extends State<GridGesturePage> {
  List<bool> selected = List.generate(9, (_) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Grid Gesture")),
      body: Column(
        children: [
          Text(AppConstants.studentId),
          Expanded(
            child: GridView.builder(
              itemCount: 9,
              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selected[index] = !selected[index];
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.all(8),
                    color: selected[index] ? Colors.blue : Colors.grey[300],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}