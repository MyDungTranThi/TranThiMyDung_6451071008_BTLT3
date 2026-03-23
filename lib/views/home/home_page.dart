import 'package:flutter/material.dart';
import '../../widgets/menu_card.dart';
import '../bai1_tap_basic/tap_basic_page.dart';
import '../bai2_double_tap/double_tap_page.dart';
import '../bai3_long_press/long_press_page.dart';
import '../bai4_tap_counter/tap_counter_page.dart';
import '../bai5_pointer_event/pointer_event_page.dart';
import '../../utils/constants.dart';
import '../bai6_drag_circle/drag_circle_page.dart';
import '../bai7_custom_slider/custom_slider_page.dart';
import '../bai8_grid_gesture/grid_gesture_page.dart';
import '../bai9_swipe_image/swipe_image_page.dart';
import '../bai10_dismissible/dismissible_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Gesture Demo")),
      body: Column(
        children: [
          SizedBox(height: 10),
          Text(
            AppConstants.studentId,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: EdgeInsets.all(16),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                MenuCard(
                  title: "Bài 1\nTap Basic",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TapBasicPage()),
                    );
                  },
                ),
                MenuCard(
                  title: "Bài 2\nDouble Tap",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DoubleTapPage()),
                    );
                  },
                ),
                MenuCard(
                  title: "Bài 3\nLong Press",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => LongPressPage()),
                    );
                  },
                ),
                MenuCard(
                  title: "Bài 4\nTap Counter",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => TapCounterPage()),
                    );
                  },
                ),
                MenuCard(
                  title: "Bài 5\nPointer Event",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PointerEventPage()),
                    );
                  },
                ),
                MenuCard(
                  title: "Bài 6\nDrag",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DragCirclePage()),
                  ),
                ),

                MenuCard(
                  title: "Bài 7\nSlider",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CustomSliderPage()),
                  ),
                ),

                MenuCard(
                  title: "Bài 8\nGrid",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => GridGesturePage()),
                  ),
                ),

                MenuCard(
                  title: "Bài 9\nSwipe",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SwipeImagePage()),
                  ),
                ),

                MenuCard(
                  title: "Bài 10\nDismiss",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DismissiblePage()),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
