class League {
  final String id;
  final String name;
  final String? description;
  final String? logoUrl;
  final String? country;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  League({
    required this.id,
    required this.name,
    this.description,
    this.logoUrl,
    this.country,
    this.createdAt,
    this.updatedAt,
  });
}
