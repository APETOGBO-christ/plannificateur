import 'package:flutter/material.dart';
import 'declaration.dart';

class CircularTargetIcon extends StatelessWidget {
  const CircularTargetIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: raduis),
            ),
          ),

          Container(
            width: 30,
            height: 30,

            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: Colors.blueAccent, width: 3),
            ),
          ),

          Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }
}
