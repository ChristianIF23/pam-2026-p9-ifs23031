class GenreModel {
  final int id;
  final String name;
  final String description;
  final String createdAt;

  GenreModel({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
  });

  factory GenreModel.fromJson(Map<String, dynamic> json) {
    return GenreModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      createdAt: json['created_at'] ?? '',
    );
  }
}
