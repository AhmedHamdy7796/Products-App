import 'package:flutter/material.dart';


class WelcomBackWidget extends StatelessWidget {
  const WelcomBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hi, Wecome Back! 👋',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w600,
                color: Color(0xff000000),
              ),
            ),

            Text(
              'Hello again, you’ve been missed!',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff999EA1),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
