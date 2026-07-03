import '../utils/api_service.dart';
import '../models/category_model.dart';

class CategoryRepository {
  Future<List<CategoryModel>> getAll() async {
    final response = await ApiService.dio.get('/categories');
    final List data = response.data['data'];
    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<CategoryModel> getById(int id) async {
    final response = await ApiService.dio.get('/categories/$id');
    return CategoryModel.fromJson(response.data['data']);
  }

  Future<CategoryModel> create({
    required String name,
    String? description,
  }) async {
    final response = await ApiService.dio.post('/categories', data: {
      'name': name,
      'description': description,
    });
    return CategoryModel.fromJson(response.data['data']);
  }

  Future<CategoryModel> update({
    required int id,
    required String name,
    String? description,
  }) async {
    final response = await ApiService.dio.put('/categories/$id', data: {
      'name': name,
      'description': description,
    });
    return CategoryModel.fromJson(response.data['data']);
  }

  Future<void> delete(int id) async {
    await ApiService.dio.delete('/categories/$id');
  }
}
