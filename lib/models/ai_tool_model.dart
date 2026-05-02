class AIToolModel {
  final String id;
  final String name;
  final String categoryId;
  final String description;
  final String url;
  final String logoUrl;
  bool isFavorite;

  AIToolModel({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.description,
    required this.url,
    required this.logoUrl,
    this.isFavorite = false,
  });
}