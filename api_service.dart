import 'package:dio/dio.dart';

class ApiService {
  // chat code
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: "https://jsonplaceholder.typicode.com",
      connectTimeout: Duration(seconds: 5),
      receiveTimeout: Duration(seconds: 5),
    ),
  );

  Future<Map<String, dynamic>> getPost() async {
    try {
      Response response = await _dio.get('/posts/1');
      return response.data;
    } catch (e) {
      throw Exception("Lỗi khi gọi API: $e");
    }
  }
}
