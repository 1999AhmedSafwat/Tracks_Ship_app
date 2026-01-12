import 'package:dio/dio.dart';

class ApiService {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://munsam.anvil.app/_/api/',
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  static Future<Response> sendUserData({
    required String name,
    required String email,
  }) async {
    try {
      final response = await dio.post(
        'create_task',
        data: {
          'name': name,
          'email': email,
        },
      );
      return response;
    } on DioException catch (e) {
      throw Exception(e.response?.data ?? 'Server Error');
    }
  }
}
