class RegionModel {
  final String name;
  final String description;
  final String image;
  final List<String> traditions;

  RegionModel({
    required this.name,
    required this.description,
    required this.image,
    required this.traditions,
  });

  factory RegionModel.fromMap(Map<String, dynamic> map) {
    return RegionModel(
      name: map["name"] ?? "",
      description: map["description"] ?? "",
      image: map["image"] ?? "",
      traditions: List<String>.from(map["traditions"] ?? []),
    );
  }
}
