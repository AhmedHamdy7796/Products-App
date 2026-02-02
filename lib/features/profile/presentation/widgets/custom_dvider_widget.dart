import 'package:flutter/material.dart';

class CustomDviderWidget extends StatelessWidget {
  const CustomDviderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Divider(thickness: 1, color: Colors.black),
    );
  }
}
