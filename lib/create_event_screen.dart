import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class CreateEventScreen extends StatefulWidget {
  final List<String> categories;
  final Function(Map<String, dynamic> event) onEventCreated;

  const CreateEventScreen({
    Key? key,
    required this.categories,
    required this.onEventCreated,
  }) : super(key: key);

  @override
  _CreateEventScreenState createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String selectedLocation = 'Gallery Hall';
  String? selectedCategory;

  final List<String> locations = [
    'Gallery Hall',
    'Auditorium',
    'Open Ground',
    'Campus Lawn',
  ];

  File? _selectedImage;
  Uint8List? _webImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.categories.isNotEmpty ? widget.categories[0] : null;
  }

  Future<void> pickImage() async {
    if (kIsWeb) {
      final result = await FilePicker.platform.pickFiles(type: FileType.image);
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _webImage = result.files.first.bytes;
          _selectedImage = null;
        });
      }
    } else {
      try {
        final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
        if (pickedFile != null) {
          setState(() {
            _selectedImage = File(pickedFile.path);
            _webImage = null;
          });
        }
      } catch (e) {
        print('Error picking image: $e');
      }
    }
  }

  void _createEvent() {
    if (nameController.text.trim().isEmpty || selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Event name and date are required.")),
      );
      return;
    }
    final event = {
      'title': nameController.text.trim(),
      'image': kIsWeb && _webImage != null
          ? _webImage
          : _selectedImage != null
          ? _selectedImage!.path
          : 'assets/default_event.jpg',
      'date': selectedDate == null
          ? ''
          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
      'time': selectedTime == null ? '' : selectedTime!.format(context),
      'location': selectedLocation,
      'description': descController.text,
      'category': selectedCategory ?? 'General',
    };
    widget.onEventCreated(event);
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Event created!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = Color(0xFFFAF9E1);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text('Create Event'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  color: bgColor,
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: kIsWeb && _webImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.memory(
                    _webImage!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
                    : _selectedImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.file(
                    _selectedImage!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate_outlined,
                        size: 50, color: Colors.grey),
                    SizedBox(height: 8),
                    Text(
                      'Upload Picture',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: InputDecoration(
                labelText: 'Event Category',
                border: OutlineInputBorder(),
              ),
              items: widget.categories
                  .map((category) => DropdownMenuItem(
                child: Text(category),
                value: category,
              ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedCategory = val;
                });
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: 'Enter Event Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.calendar_today_outlined),
                    label: Text(selectedDate == null
                        ? 'Select Date'
                        : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'),
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime(2100),
                      );
                      if (pickedDate != null) {
                        setState(() {
                          selectedDate = pickedDate;
                        });
                      }
                    },
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(Icons.access_time),
                    label: Text(selectedTime == null
                        ? 'Select Time'
                        : selectedTime!.format(context)),
                    onPressed: () async {
                      final pickedTime = await showTimePicker(
                        context: context,
                        initialTime: TimeOfDay.now(),
                      );
                      if (pickedTime != null) {
                        setState(() {
                          selectedTime = pickedTime;
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedLocation,
              decoration: InputDecoration(
                labelText: 'Location',
                border: OutlineInputBorder(),
              ),
              items: locations
                  .map((location) => DropdownMenuItem(
                child: Text(location),
                value: location,
              ))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  selectedLocation = val!;
                });
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: descController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _createEvent,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text('Create Event', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
