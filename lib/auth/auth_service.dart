import 'package:berekeapp/auth/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

import '../navigator.dart';

class AuthService {
  final tokenStorage = TokenStorage();
  final Dio _dio = Dio(
      BaseOptions(
        baseUrl: 'http://192.168.1.2:8080'
      )
  );

  final Dio _authDio = Dio(BaseOptions(baseUrl: 'http://192.168.1.2:8080'))
    ..interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          error: true,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
    );

  AuthService() {
    _dio.interceptors.addAll(
      [
        InterceptorsWrapper(
          onRequest: (options, handler) async {
            String? accessToken = await tokenStorage.getAccessToken();
            if (accessToken != null) {
              options.headers['Authorization'] = 'Bearer $accessToken';
            }
            return handler.next(options);
          },
          onError: (DioException e, handler) async {
            String? refreshToken = await tokenStorage.getRefreshToken();
            if (e.response?.statusCode == 401 && refreshToken != null) {
              try {
                final refreshResponse =
                await _authDio.post('/auth/refresh', options: Options(headers: {'Authorization': 'Bearer $refreshToken'}));
                await tokenStorage.saveTokens(
                    refreshResponse.data['accessToken'],
                    refreshResponse.data['refreshToken']
                );

                final retryRequest = e.requestOptions;
                retryRequest.headers['Authorization'] = 'Bearer ${refreshResponse.data['accessToken']}';
                final clonedResponse = await _dio.fetch(retryRequest);
                return handler.resolve(clonedResponse);
              } catch (e) {
                debugPrint('ERROR:::::$e');
                await tokenStorage.deleteTokens();
                navigatorKey.currentState?.popAndPushNamed('/login', result: (route) => false);
                if (e is DioException) {
                  return handler.reject(e);
                } else {
                  return handler.reject(
                    DioException(
                      requestOptions: e is DioException ? e.requestOptions : RequestOptions(path: ''),
                      error: e,
                      type: DioExceptionType.unknown,
                    ),
                  );
                }
              }
            }
            return handler.next(e);
          },
        ),
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          error: true,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      ]
    );
  }

  Future<bool> login(String username, String password) async {
    try {
      final response = await _dio.post('/auth/login', data: {
        'username': username,
        'password': password,
      });
      await tokenStorage.saveTokens(response.data['accessToken'], response.data['refreshToken']);
      return true;
    } catch (e) {
      debugPrint('Login failed: $e');
      return false;
    }
  }

  Dio get dio => _dio;
}