import 'package:berekeapp/menu/model/user.dart';

import '../auth/auth_service.dart';

class MenuApi {
  final AuthService _authService;

  MenuApi(this._authService);

  Future<User> getUser() async {
      final response = await _authService.dio.get('/user');

      return User(response.data['username'] ?? '', response.data['userId'] ?? '');
  }
}