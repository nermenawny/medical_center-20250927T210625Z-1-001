import 'package:dio/dio.dart';
import 'package:medical_center/Core/api/database/cachehelper.dart';
import 'package:medical_center/Core/api/endpoints.dart';

class ApiInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers[ApiKey.token] = CacheHelper.getData(key: ApiKey.token) != null
        ? "${CacheHelper.getData(key: ApiKey.token)}"
        : null;
    super.onRequest(options, handler);
  }
}