class CategoryModel {
  final int id;
  final String name;
  final String? description;
  final int userId;
  final int? productsCount;
  final String? createdAt;

  const CategoryModel({
    required this.id,
    required this.name,
    this.description,
    required this.userId,
    this.productsCount,
    this.createdAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      userId: json['user_id'],
      productsCount: json['products_count'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'user_id': userId,
        'products_count': productsCount,
        'created_at': createdAt,
      };
}
