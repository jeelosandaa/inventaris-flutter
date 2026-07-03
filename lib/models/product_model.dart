import 'category_model.dart';

class ProductModel {
  final int id;
  final String name;
  final String? description;
  final double price;
  final int stock;
  final String unit;
  final int categoryId;
  final int userId;
  final CategoryModel? category;
  final String? createdAt;

  const ProductModel({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    required this.stock,
    required this.unit,
    required this.categoryId,
    required this.userId,
    this.category,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      price: double.parse(json['price'].toString()),
      stock: json['stock'],
      unit: json['unit'],
      categoryId: json['category_id'],
      userId: json['user_id'],
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'])
          : null,
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'price': price,
        'stock': stock,
        'unit': unit,
        'category_id': categoryId,
        'user_id': userId,
        'created_at': createdAt,
      };
}
