import '../utils/api_service.dart';
import '../models/product_model.dart';

class ProductRepository {
  Future<List<ProductModel>> getAll({int? categoryId, String? search}) async {
    final queryParams = <String, dynamic>{};
    if (categoryId != null) queryParams['category_id'] = categoryId;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;

    final response = await ApiService.dio.get(
      '/products',
      queryParameters: queryParams,
    );
    final List data = response.data['data'];
    return data.map((e) => ProductModel.fromJson(e)).toList();
  }

  Future<ProductModel> getById(int id) async {
    final response = await ApiService.dio.get('/products/$id');
    return ProductModel.fromJson(response.data['data']);
  }

  Future<ProductModel> create({
    required String name,
    String? description,
    required double price,
    required int stock,
    required String unit,
    required int categoryId,
  }) async {
    final response = await ApiService.dio.post('/products', data: {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'unit': unit,
      'category_id': categoryId,
    });
    return ProductModel.fromJson(response.data['data']);
  }

  Future<ProductModel> update({
    required int id,
    required String name,
    String? description,
    required double price,
    required int stock,
    required String unit,
    required int categoryId,
  }) async {
    final response = await ApiService.dio.put('/products/$id', data: {
      'name': name,
      'description': description,
      'price': price,
      'stock': stock,
      'unit': unit,
      'category_id': categoryId,
    });
    return ProductModel.fromJson(response.data['data']);
  }

  Future<void> delete(int id) async {
    await ApiService.dio.delete('/products/$id');
  }
}
