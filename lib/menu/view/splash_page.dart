import 'package:flutter/material.dart';
import '../../auth/token_storage.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  final _tokenStorage = TokenStorage();

  @override
  void initState() {
    super.initState();
    _checkAuth();
  }

  Future<void> _checkAuth() async {
    String? accessToken;
    try {
      accessToken = await _tokenStorage.getAccessToken();
    } catch (e) {
      accessToken = null;
    }
    Navigator.pushReplacementNamed(context, accessToken != null ? '/menu' : '/login');
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
