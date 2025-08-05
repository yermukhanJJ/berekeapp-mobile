import 'package:flutter/cupertino.dart';

import '../auth/auth_service.dart';

class ApiService {
  final AuthService _authService;

  ApiService(this._authService);

  Future<void> saveProduct(Map<String, dynamic> data) async {
    try {
      final response = await _authService.dio.post(
        'https://your.api/products',
        data: data,
      );
      debugPrint('Product saved: ${response.data}');
    } catch (e) {
      debugPrint('Save failed: $e');
    }
  }
}