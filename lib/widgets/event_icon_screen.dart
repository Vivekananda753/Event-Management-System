import 'package:flutter/material.dart';

class EventsIconScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6DE),
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Events',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
              ),
            ),
            SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/logo.jpg'), // Mee logo image path
            ),
          ],
        ),
      ),
    );
  }
}
