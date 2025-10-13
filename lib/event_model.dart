class Event {
  String category;
  String title;
  String imagePath;
  String date;       // e.g. 'Fri, Sept 5'
  String time;       // e.g. '11:00 AM'
  String location;
  int attendeeCount;
  String description;

  Event({
    required this.category,
    required this.title,
    required this.imagePath,
    required this.date,
    required this.time,
    required this.location,
    this.attendeeCount = 0,
    this.description = '',
  });
}
