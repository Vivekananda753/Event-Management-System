import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'event_details_page.dart';

class EventHistoryScreen extends StatefulWidget {
  final List<Map<String, dynamic>> allEvents;

  EventHistoryScreen({Key? key, required this.allEvents}) : super(key: key);

  @override
  State<EventHistoryScreen> createState() => _EventHistoryScreenState();
}

class _EventHistoryScreenState extends State<EventHistoryScreen> {
  int selectedTab = 0; // 0 = Upcoming, 1 = Past

  List<Map<String, dynamic>> get filteredEvents {
    final now = DateTime.now();

    // Note: Using 'date' and 'time' keys to parse DateTime
    return widget.allEvents.where((event) {
      final dateStr = event['date'] ?? '';
      final timeStr = event['time'] ?? '';
      final eventDate = _parseEventDate(dateStr, timeStr); // <-- changed

      return selectedTab == 0
          ? eventDate.isAfter(now) || eventDate.isAtSameMomentAs(now)
          : eventDate.isBefore(now);
    }).toList();
  }

  // Only MODIFIED this function below, everything else unchanged
  DateTime _parseEventDate(String dateStr, String timeStr) {
    try {
      if (dateStr.isEmpty) return DateTime.now();
      if (timeStr.isNotEmpty) {
        // If time provided, expect format like "10/10/2025 10:00 AM"
        return DateFormat('dd/MM/yyyy hh:mm a').parse('$dateStr $timeStr');
      } else {
        // Only date string, format "10/10/2025"
        return DateFormat('dd/MM/yyyy').parse(dateStr);
      }
    } catch (e) {
      return DateTime.now();
    }
  }
  // End of modification—rest of code stays as is

  @override
  Widget build(BuildContext context) {
    final bgColor = Color(0xFFF6F6DE);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: bgColor,
        leading: BackButton(color: Colors.black),
        title: Text(
          "Events History",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              children: [
                ToggleButton(
                  label: "UPCOMING",
                  selected: selectedTab == 0,
                  onTap: () => setState(() => selectedTab = 0),
                ),
                const SizedBox(width: 10),
                ToggleButton(
                  label: "PAST EVENTS",
                  selected: selectedTab == 1,
                  onTap: () => setState(() => selectedTab = 1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.builder(
              itemCount: filteredEvents.length,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemBuilder: (ctx, idx) {
                final item = filteredEvents[idx];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: bgColor,
                    elevation: 0.5,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(8),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          item['image'] ?? 'assets/default_event.jpg',
                          width: 54,
                          height: 54,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item['date']} ${item['time']}',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.blue[800],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item['title'] ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on_outlined, color: Colors.black, size: 15),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                item['location'] ?? '',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context, MaterialPageRoute(
                          builder: (context) => EventDetailsPage(event: item),
                        ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: bgColor,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedIconTheme: const IconThemeData(color: Colors.black87, size: 28),
        unselectedIconTheme: const IconThemeData(color: Colors.black87, size: 28),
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
}

class ToggleButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const ToggleButton({
    Key? key,
    required this.label,
    required this.selected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 36,
          decoration: BoxDecoration(
            color: selected ? Colors.black12 : const Color(0xFFF6F6DE),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? Colors.black87 : const Color(0xFFF6F6DE),
              width: selected ? 2.0 : 1.2,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: selected ? Colors.black : Colors.grey[600],
              letterSpacing: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}
