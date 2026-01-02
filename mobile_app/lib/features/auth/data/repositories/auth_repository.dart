import '../../../../core/services/api_service.dart';
import '../../../../core/services/storage_service.dart';
import '../models/user_model.dart';

class AuthRepository {
  Future<UserModel> login(String email, String password) async {
    try {
      final data = await apiService.post(
        '/users/login',
        data: {'email': email, 'password': password},
      );

      // Backend now returns { user: {...}, token: "..." }
      final user = UserModel.fromJson(data['user']);
      final token = data['token'];

      await storageService.saveAuthData(token, user.id, user.name);

      return user;
    } catch (e) {
      // Rethrowing the cleaned exception from ApiService
      rethrow;
    }
  }

  Future<UserModel> register(
    String name,
    String email,
    String password,
    String role,
  ) async {
    try {
      final data = await apiService.post(
        '/users/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'role': role,
        },
      );
      return UserModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }
}

final authRepository = AuthRepository();
