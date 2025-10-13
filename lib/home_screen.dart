import 'event_details_page.dart';
import 'event_history_screen.dart';
import 'filter_screen.dart';
import 'create_event_screen.dart';
import 'CalendarScreen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<String> categories = ['Education', 'Csar', 'Sports', 'N'];
  String selectedCategory = 'Education';
  List<Map<String, dynamic>> _events = [];
  late Box box;

  @override
  void initState() {
    super.initState();
    box = Hive.box('eventsBox');
    final saved = box.get('events');
    if (saved != null) {
      _events = List<Map<String, dynamic>>.from(saved as List);
    } else {
      _events = [
        {
          'title': 'Dussehra Celebrations',
          'image': 'assets/dussehra.jpg',
          'date': '10/10/2025',
          'time': '10:00 AM',
          'location': 'GALLERY HALL',
          'description': 'Enjoy Dussehra with all!',
          'category': 'Education',
        },
        {
          'title': 'Diwali Celebrations',
          'image': 'assets/diwali.jpg',
          'date': '15/10/2025',
          'time': '06:00 PM',
          'location': 'AUDITORIUM',
          'description': 'Diwali party with fun events!',
          'category': 'Csar',
        },
        {
          'title': 'Sports Meet 2025',
          'image': 'assets/sports.jpg',
          'date': '20/11/2025',
          'time': '09:00 AM',
          'location': 'OPEN GROUND',
          'description': 'Annual sports meet for all students.',
          'category': 'Sports',
        },
      ];
      box.put('events', _events);
    }
    setState(() {});
  }

  void _onBottomNavTap(int index) {
    setState(() => _selectedIndex = index);

    if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CalendarScreen(events: _events),
        ),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CreateEventScreen(
            categories: categories,
            onEventCreated: (event) {
              final newEvent = {
                'title': event['title'] ?? 'Untitled Event',
                'image': event['image'] ?? 'assets/default_event.jpg',
                'date': event['date'] ?? '',
                'time': event['time'] ?? '',
                'location': event['location'] ?? '',
                'description': event['description'] ?? '',
                'category': event['category'] ?? 'General',
              };
              setState(() {
                _events.add(newEvent);
                box.put('events', _events); // Save persistently
              });
            },
          ),
        ),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => EventHistoryScreen(allEvents: _events),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = Color(0xFFFAF9E1);

    List<Map<String, dynamic>> filteredEvents =
    _events.where((event) => event['category'] == selectedCategory).toList();

    return Scaffold(
      backgroundColor: bgColor,
      drawer: Drawer(
        backgroundColor: bgColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: bgColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    radius: 30,
                    child: Icon(Icons.school, size: 40, color: bgColor),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'College Events',
                    style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Welcome, Vivek',
                    style: TextStyle(color: Colors.black54, fontSize: 14),
                  ),
                ],
              ),
            ),
            _menuItem(context, Icons.home, 'Home', Colors.black),
            _menuItem(context, Icons.event, 'Events', Colors.black),
            _menuItem(context, Icons.add_circle, 'Create Event', Colors.black),
            _menuItem(context, Icons.assignment_turned_in, 'My Registrations', Colors.black),
            _menuItem(context, Icons.person, 'Profile', Colors.black),
            Divider(color: Colors.black54),
            _menuItem(context, Icons.settings, 'Settings', Colors.black),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage('assets/logo.jpg'),
                    radius: 30,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Welcome Vivek',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: bgColor,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 24),
              Row(
                children: [
                  Icon(Icons.search, color: Colors.black),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search...",
                        hintStyle: TextStyle(color: Colors.black87),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FilterScreen()),
                      );
                    },
                    icon: Icon(Icons.filter_list, color: Colors.black),
                    label: Text('Filters', style: TextStyle(color: Colors.black)),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.black),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      backgroundColor: bgColor,
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    bool isSelected = selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            selectedCategory = category;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected ? Colors.blue.shade300 : bgColor,
                          side: BorderSide(color: Colors.black),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                child: filteredEvents.isEmpty
                    ? Center(
                    child: Text('No events in this category',
                        style: TextStyle(color: Colors.black54)))
                    : ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredEvents.length,
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  itemBuilder: (context, index) {
                    final event = filteredEvents[index];
                    return Container(
                      width: 200,
                      margin: EdgeInsets.only(right: 12),
                      child: Card(
                        elevation: 3,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              (event['image'] != null && event['image'].toString().isNotEmpty)
                                  ? Image.asset(
                                event['image'] ?? 'assets/default_event.jpg',
                                height: 110,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              )
                                  : Container(
                                height: 110,
                                color: Colors.grey[300],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      event['title'] ?? '',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Icon(Icons.calendar_today, size: 14, color: Colors.black54),
                                        SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            event['date'] ?? '',
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(fontSize: 12, color: Colors.black54),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(Icons.access_time, size: 14, color: Colors.black54),
                                        SizedBox(width: 4),
                                        Text(
                                          event['time'] ?? '',
                                          style: TextStyle(fontSize: 12, color: Colors.black54),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on, size: 14, color: Colors.black54),
                                        SizedBox(width: 4),
                                        Flexible(
                                          child: Text(
                                            event['location'] ?? '',
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(fontSize: 12, color: Colors.black54),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      event['description'] ?? '',
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(fontSize: 13, color: Colors.black87),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: bgColor,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String title, Color color) {
    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w600, color: color)),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }
}
