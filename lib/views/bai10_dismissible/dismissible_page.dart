import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class DismissiblePage extends StatefulWidget {
  @override
  _DismissiblePageState createState() => _DismissiblePageState();
}

class _DismissiblePageState extends State<DismissiblePage> {
  List<String> items = ["Item 1", "Item 2", "Item 3", "Item 4"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dismissible List")),
      body: Column(
        children: [
          Text(AppConstants.studentId),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (_, i) {
                return Dismissible(
                  key: Key(items[i]),
                  onDismissed: (_) {
                    setState(() {
                      items.removeAt(i);
                    });
                  },
                  background: Container(color: Colors.red),
                  child: ListTile(title: Text(items[i])),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}