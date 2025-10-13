import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'create_event_screen.dart';
import 'dart:typed_data';

class CalendarScreen extends StatefulWidget {
  final List<Map<String, dynamic>> events;
  const CalendarScreen({Key? key, required this.events}) : super(key: key);

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  late List<Map<String, dynamic>> _events;
  late Map<DateTime, List<Map<String, dynamic>>> _eventsByDate;
  final List<String> _allCategories = ['Education', 'Csar', 'Sports', 'N'];
  Set<String> _selectedCategories = {};
  late Box box;

  @override
  void initState() {
    super.initState();
    box = Hive.box('eventsBox');
    _loadEvents();
    _selectedDay = DateTime.now();
    _selectedCategories = Set.of(_allCategories);
  }

  void _loadEvents() {
    final saved = box.get('events');
    if (saved != null) {
      _events = List<Map<String, dynamic>>.from(saved);
    } else {
      _events = widget.events;
    }
    _eventsByDate = _buildEventsByDate(_events);
    setState(() {});
  }

  Map<DateTime, List<Map<String, dynamic>>> _buildEventsByDate(List<Map<String, dynamic>> events) {
    final map = <DateTime, List<Map<String, dynamic>>>{};
    for (var event in events) {
      final dateStr = event['date'] ?? '';
      final timeStr = event['time'] ?? '';
      try {
        final dt = timeStr.isNotEmpty
            ? DateFormat('dd/MM/yyyy hh:mm a').parse('$dateStr $timeStr')
            : DateFormat('dd/MM/yyyy').parse(dateStr);
        final day = DateTime(dt.year, dt.month, dt.day);
        map.putIfAbsent(day, () => []);
        map[day]!.add(event);
      } catch (_) {}
    }
    return map;
  }

  List<Map<String, dynamic>> getEventsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    final orig = _eventsByDate[key] ?? [];
    return orig.where((e) => _selectedCategories.contains(e['category'])).toList();
  }

  void _openCreateEvent() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CreateEventScreen(
          categories: _allCategories,
          onEventCreated: (event) {
            _events.add(event);
            box.put('events', _events);
            setState(() {
              _eventsByDate = _buildEventsByDate(_events);
            });
          },
        ),
      ),
    );
    final saved = box.get('events');
    if (saved != null) setState(() => _events = List<Map<String, dynamic>>.from(saved));
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Color(0xFFFAF9E1);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        title: Text('Calendar', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
              onPressed: _openCreateEvent,
              icon: Icon(Icons.add, color: Colors.white),
              label: Text('Add Event', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 720;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isWide) _buildFilters(bgColor),
              Expanded(
                flex: 5,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isWide ? 32 : 8, vertical: 16),
                  child: Column(
                    children: [
                      TableCalendar(
                        firstDay: DateTime.utc(2023, 1, 1),
                        lastDay: DateTime.utc(2030, 12, 31),
                        focusedDay: _focusedDay,
                        selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                        eventLoader: getEventsForDay,
                        onDaySelected: (selected, focusedDay) {
                          setState(() {
                            _selectedDay = selected;
                            _focusedDay = focusedDay;
                          });
                        },
                        calendarStyle: CalendarStyle(
                          todayDecoration: BoxDecoration(
                            color: Colors.blue.shade100,
                            shape: BoxShape.circle,
                          ),
                          selectedDecoration: BoxDecoration(
                            color: Colors.blue.shade700,
                            shape: BoxShape.circle,
                          ),
                          markerDecoration: BoxDecoration(
                            color: Colors.blue.shade600,
                            shape: BoxShape.circle,
                          ),
                          markerSize: 7,
                          markersAlignment: Alignment.bottomCenter,
                          outsideTextStyle: TextStyle(color: Colors.black26),
                        ),
                        headerStyle: HeaderStyle(
                          titleCentered: true,
                          formatButtonVisible: false,
                          titleTextStyle: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                          leftChevronIcon: Icon(Icons.chevron_left, color: Colors.black, size: 28),
                          rightChevronIcon: Icon(Icons.chevron_right, color: Colors.black, size: 28),
                        ),
                      ),
                      SizedBox(height: 15),
                      Expanded(
                        child: getEventsForDay(_selectedDay!).isEmpty
                            ? Center(child: Text("No events for this day", style: TextStyle(color: Colors.black54)))
                            : ListView(
                          children: getEventsForDay(_selectedDay!).map((event) =>
                              Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: _eventCard(event, bgColor),
                              )
                          ).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilters(Color bgColor) {
    return Container(
      width: 180,
      padding: EdgeInsets.only(right: 24, top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Filters',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54, fontSize: 16)),
          SizedBox(height: 18),
          ..._allCategories.map((cat) => Row(
            children: [
              Checkbox(
                  value: _selectedCategories.contains(cat),
                  onChanged: (val) {
                    setState(() {
                      if (val == true) {
                        _selectedCategories.add(cat);
                      } else {
                        _selectedCategories.remove(cat);
                      }
                    });
                  }),
              Text(cat)
            ],
          )),
        ],
      ),
    );
  }

  Widget _eventCard(Map<String, dynamic> event, Color bgColor) {
    Widget imageWidget;

    if (event['image'] != null) {
      if (event['image'] is Uint8List) {
        imageWidget = ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.memory(
            event['image'],
            height: 52,
            width: 56,
            fit: BoxFit.cover,
          ),
        );
      } else if (event['image'] is String && event['image'].toString().isNotEmpty) {
        imageWidget = ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            event['image'],
            height: 52,
            width: 56,
            fit: BoxFit.cover,
          ),
        );
      } else {
        imageWidget = Container(width: 56, height: 52, color: Colors.grey[300]);
      }
    } else {
      imageWidget = Container(width: 56, height: 52, color: Colors.grey[300]);
    }

    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            imageWidget,
            SizedBox(width: 14),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(event['title'] ?? '', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Row(children: [
                      Icon(Icons.calendar_today, size: 13, color: Colors.black38),
                      SizedBox(width: 5),
                      Text('${event['date']}', style: TextStyle(fontSize: 12, color: Colors.black54))
                    ]),
                    Row(children: [
                      Icon(Icons.access_time, size: 13, color: Colors.black38),
                      SizedBox(width: 5),
                      Text('${event['time']}', style: TextStyle(fontSize: 12, color: Colors.black54))
                    ]),
                    Row(children: [
                      Icon(Icons.location_on, size: 13, color: Colors.black38),
                      SizedBox(width: 5),
                      Flexible(child: Text('${event['location']}', style: TextStyle(fontSize: 12, color: Colors.black54), overflow: TextOverflow.ellipsis))
                    ]),
                  ]
              ),
            )
          ],
        ),
      ),
    );
  }
}
