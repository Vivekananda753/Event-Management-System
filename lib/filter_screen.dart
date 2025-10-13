import 'package:flutter/material.dart';

class FilterScreen extends StatefulWidget {
  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  int selectedCategory = 2;
  int selectedDate = 1; // Today, Tomorrow, This Week, or Custom
  int selectedTime = -1;
  String location = 'New York, USA';
  DateTime? customDate;

  List<Map<String, dynamic>> categories = [
    {'icon': Icons.sports_soccer, 'label': 'Sports'},
    {'icon': Icons.music_note, 'label': 'Csar'},
    {'icon': Icons.school, 'label': 'Education'},
    {'icon': Icons.military_tech, 'label': 'Ncc'},
    {'icon': Icons.fastfood, 'label': 'Food'},
  ];

  List<String> timings = ['Morning', 'Afternoon', 'Evening'];

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 1),
      lastDate: DateTime(DateTime.now().year + 2),
      builder: (ctx, child) => Theme(data: Theme.of(context).copyWith(
        colorScheme: ColorScheme.light(
          primary: Colors.black,
          onPrimary: Colors.white,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
      ), child: child!),
    );
    if (picked != null) {
      setState(() {
        customDate = picked;
        selectedDate = 3; // Custom
      });
    }
  }

  Future<void> _pickLocation(BuildContext context) async {
    // This is only a demo location picker; replace with a real implementation if needed
    final newLoc = await showDialog<String>(
        context: context,
        builder: (ctx) {
          TextEditingController c = TextEditingController(text: location);
          return AlertDialog(
            title: Text('Select Location'),
            content: TextField(controller: c, decoration: InputDecoration(hintText: "Enter location")),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, c.text),
                child: Text('OK'),
              ),
            ],
          );
        }
    );
    if (newLoc != null && newLoc.isNotEmpty) {
      setState(() {
        location = newLoc;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = Color(0xFFFAF9E1);

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.purple, width: 2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.purple),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text('Search',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
                ],
              ),
              SizedBox(height: 15),

              // Search bar with filter button
              Row(
                children: [
                  Icon(Icons.search, color: Colors.black),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Search...",
                        hintStyle: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () {},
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

              Text('Filter', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              SizedBox(height: 10),

              SizedBox(
                height: 39,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, idx) => SizedBox(width: 10),
                  itemBuilder: (context, i) {
                    bool isSelected = i == selectedCategory;
                    return OutlinedButton(
                      onPressed: () => setState(() => selectedCategory = i),
                      child: Text(
                        categories[i]['label'],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: bgColor,
                        side: BorderSide(color: Colors.black, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 6),
                        elevation: 0,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 24),

              Text('Time & Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SizedBox(height: 10),

              Row(
                children: [
                  _dateChip('Today', 0),
                  SizedBox(width: 9),
                  _dateChip('Tomorrow', 1),
                  SizedBox(width: 9),
                  _dateChip('This week', 2),
                  SizedBox(width: 9),
                  OutlinedButton.icon(
                    icon: Icon(Icons.calendar_today, size: 17, color: Colors.black),
                    label: Text(
                      customDate != null
                          ? "${customDate!.day}/${customDate!.month}/${customDate!.year}"
                          : "Pick Date",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.black, fontSize: 13),
                    ),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.black, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    ),
                    onPressed: () => _pickDate(context),
                  )
                ],
              ),
              SizedBox(height: 10),

              Text('Timing', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SizedBox(height: 10),
              Row(
                children: List.generate(timings.length, (index) {
                  bool isSelected = index == selectedTime;
                  return Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: OutlinedButton(
                      onPressed: () => setState(() => selectedTime = index),
                      child: Text(
                        timings[index],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isSelected ? Colors.black : Colors.white,
                        side: BorderSide(color: Colors.black, width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 6),
                        foregroundColor: isSelected ? Colors.white : Colors.black,
                      ),
                    ),
                  );
                }),
              ),
              SizedBox(height: 10),

              Text('Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              SizedBox(height: 9),

              GestureDetector(
                onTap: () => _pickLocation(context),
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),
                      Icon(Icons.location_on, color: Colors.black),
                      SizedBox(width: 8),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Text(
                            location,
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: Colors.black),
                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        setState(() {
                          selectedCategory = 2;
                          selectedDate = 1;
                          selectedTime = -1;
                          customDate = null;
                          location = 'New York, USA';
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.black, width: 2),
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text('RESET',
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        // Apply logic here
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.black, width: 2),
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text('APPLY',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dateChip(String label, int idx) {
    return OutlinedButton(
      onPressed: () => setState(() {
        selectedDate = idx;
        customDate = null;
      }),
      child: Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
      style: OutlinedButton.styleFrom(
        backgroundColor: idx == selectedDate && customDate==null ? Colors.black : Colors.white,
        side: BorderSide(color: Colors.black, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        foregroundColor: idx == selectedDate && customDate==null ? Colors.white : Colors.black,
      ),
    );
  }
}
