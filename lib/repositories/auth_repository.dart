import '../utils/api_service.dart';
import '../models/user_model.dart';

class AuthRepository {
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await ApiService.dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });

    final data = response.data['data'];
    await ApiService.saveToken(data['token']);

    return {
      'user': UserModel.fromJson(data['user']),
      'token': data['token'],
    };
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    final response = await ApiService.dio.post('/auth/register', data: {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });

    final data = response.data['data'];
    await ApiService.saveToken(data['token']);

    return {
      'user': UserModel.fromJson(data['user']),
      'token': data['token'],
    };
  }

  Future<void> logout() async {
    await ApiService.dio.post('/auth/logout');
    await ApiService.clearToken();
  }

  Future<UserModel> getProfile() async {
    final response = await ApiService.dio.get('/auth/me');
    return UserModel.fromJson(response.data['data']);
  }
}
