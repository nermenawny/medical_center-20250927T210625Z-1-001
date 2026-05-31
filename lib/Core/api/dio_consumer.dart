import 'package:dio/dio.dart';
import 'package:medical_center/Core/api/api_consumer.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;

  DioConsumer({required this.dio}) {
    dio.options.baseUrl = "http://carefirstapp.runasp.net/";
    dio.interceptors.add(LogInterceptor(
      request: true,
      requestHeader: true,
      responseHeader: true,
      requestBody: true,
      error: true,
    ));
  }

  @override
  Future<dynamic> delete(String path, {Object? data, Map<String, dynamic>? queryParameters}) async {
    try {
      final res = await dio.delete(path, data: data, queryParameters: queryParameters);
      return res.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> get(String path, {Object? data, Map<String, dynamic>? queryParameters}) async {
    try {
      final res = await dio.get(path, data: data, queryParameters: queryParameters);
      return res.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> patch(String path, {Object? data, Map<String, dynamic>? queryParameters}) async {
    try {
      final res = await dio.patch(path, data: data, queryParameters: queryParameters);
      return res.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<dynamic> post(String path, {Object? data, Map<String, dynamic>? queryParameters}) async {
    try {
      final res = await dio.post(path, data: data, queryParameters: queryParameters);
      return res.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException e) {
    if (e.response != null) {
      return Exception('API Error: ${e.response?.data['message'] ?? e.message}');
    } else {
      return Exception('Network Error: ${e.message}');
    }
  }
}