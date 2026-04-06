enum EventStatus { upcoming, online, completed }

class Event {
  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final String location;
  final String organizer;
  final String imageUrl;
  final EventStatus status;
  final String category;
  final List<String> participants;
  final List<String> topics;
  final List<String> benefits;
  final List<String> requirements;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.location,
    required this.organizer,
    required this.imageUrl,
    required this.status,
    required this.category,
    this.participants = const [],
    this.topics = const [],
    this.benefits = const [],
    this.requirements = const [],
  });
}
