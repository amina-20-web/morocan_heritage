class ArtistModel {
  final String name;
  final String bio;
  final String education;
  final String style;
  final String image;

  ArtistModel({
    required this.name,
    required this.bio,
    required this.education,
    required this.style,
    required this.image,
  });

  factory ArtistModel.fromMap(Map<String, dynamic> map) {
    return ArtistModel(
      name: map["name"] ?? "",
      bio: map["bio"] ?? "",
      education: map["education"] ?? "",
      style: map["style"] ?? "",
      image: map["image"] ?? "",
    );
  }
}
