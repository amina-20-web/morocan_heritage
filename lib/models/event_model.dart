class EventModel {
  final String title;
  final String city;
  final String date;
  final String description;
  final String image;

  EventModel({
    required this.title,
    required this.city,
    required this.date,
    required this.description,
    required this.image,
  });

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      title: map["title"] ?? "",
      city: map["city"] ?? "",
      date: map["date"] ?? "",
      description: map["description"] ?? "",
      image: map["image"] ?? "",
    );
  }
}
