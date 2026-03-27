import 'package:dio/dio.dart';
import 'package:my_first_app/MyApp/user_model.dart';

class ApiService {
  final Dio _dio = Dio();

  Future<UserModel?> login(String username, String password) async {
    try {
      final response = await _dio.post(
        'https://dummyjson.com/auth/login',
        data: {
          'username': username,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data); 
      }
    } catch (e) {
      print("Lỗi API Login: $e");
    }
    return null;
  }

  Future<UserModel> getUserProfile(int userId) async {
    try {
      final response = await _dio.get('https://dummyjson.com/users/$userId');
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw Exception("Lỗi server");
      }
    } catch (e) {
      print("Lỗi API Profile: $e");
      throw Exception("Không thể tải thông tin profile");
    }
  }

  Future<List<dynamic>> getProducts() async {
    try {
      final response = await _dio.get('https://dummyjson.com/products');
      if (response.statusCode == 200) {
        return response.data['products'];
      }
      return [];
    } catch (e) {
      print("Lỗi lấy sản phẩm: $e");
      return [];
    }
  }
}