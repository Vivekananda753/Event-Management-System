import 'package:flutter/material.dart';

class EventDetailsPage extends StatelessWidget {
  final Map<String, dynamic> event;

  const EventDetailsPage({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bgColor = Color(0xFFF4F3E9);

    String image = event['image'] ?? 'assets/default_event.jpg';
    String title = event['title'] ?? '';
    String date = event['date'] ?? '';
    String time = event['time'] ?? '';
    String location = event['location'] ?? '';
    String description = event['description'] ?? '';

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
        title: Text('Event Details',
            style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 20)),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert, color: Colors.black),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Banner Image
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  image,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 12),
              // Avatars and Invite Section (you can customize)
              Row(
                children: [
                  Stack(
                    children: [
                      CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/user1.jpg')),
                      Positioned(left: 22, child: CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/user2.jpg'))),
                      Positioned(left: 44, child: CircleAvatar(radius: 16, backgroundImage: AssetImage('assets/images/user3.jpg'))),
                    ],
                  ),
                  SizedBox(width: 70),
                  Text("+20 Going", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),
                  Spacer(),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        backgroundColor: Color(0xFFE8F1FF),
                        side: BorderSide(color: Color(0xFFE8F1FF)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)
                    ),
                    onPressed: () {},
                    child: Text("Invite", style: TextStyle(color: Color(0xFF304BFF))),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Text(title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, color: Colors.grey[700]),
                  SizedBox(width: 6),
                  Text(date, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  SizedBox(width: 18),
                  Text(time, style: TextStyle(fontSize: 15, color: Colors.grey[600])),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.location_on_outlined, color: Colors.grey[700]),
                  SizedBox(width: 6),
                  Text(location, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  SizedBox(width: 18),
                  // You can add more address details if available
                ],
              ),
              SizedBox(height: 20),
              Text("About Event", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text(
                description,
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              SizedBox(height: 28),
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 46),
                    iconColor: Color(0xFF304BFF),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    // action on join now
                  },
                  icon: Icon(Icons.arrow_forward, color: Colors.white),
                  label: Text("JOIN NOW", style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
