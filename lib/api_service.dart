import 'package:dio/dio.dart';

class ApiService {

  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://lab12.requestcatcher.com/',
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ),
  );

  Future<void> sendAuthData(String path, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(path, data: data);
      print('Success [$path]: ${response.statusCode}');
    } catch (e) {
      print('Error [$path]: $e');
    }
  }
}

final apiService = ApiService();