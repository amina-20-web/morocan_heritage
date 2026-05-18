class ArtworkModel {
  final String title;
  final String category;
  final String meaning;
  final String region;
  final String image;

  ArtworkModel({
    required this.title,
    required this.category,
    required this.meaning,
    required this.region,
    required this.image,
  });

  factory ArtworkModel.fromMap(Map<String, dynamic> map) {
    return ArtworkModel(
      title: map["title"] ?? "",
      category: map["category"] ?? "",
      meaning: map["meaning"] ?? "",
      region: map["region"] ?? "",
      image: map["image"] ?? "",
    );
  }
}
