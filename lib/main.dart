import 'package:berekeapp/menu/bloc/menu_bloc.dart';
import 'package:berekeapp/menu/menu_api.dart';
import 'package:berekeapp/menu/view/splash_page.dart';
import 'package:berekeapp/navigator.dart';
import 'package:berekeapp/product/bloc/product_bloc.dart';
import 'package:berekeapp/product/product_api.dart';
import 'package:berekeapp/product/view/product_form_page.dart';
import 'package:berekeapp/product/view/scanner_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import 'auth/auth_service.dart';
import 'auth/view/login_page.dart';
import 'menu/view/menu_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<ApiService>(create: (context) => ApiService(context.read<AuthService>())),
      ],
      child: MultiBlocProvider(
          providers: [
            BlocProvider<ProductFormBloc>(
              create: (context) => ProductFormBloc(apiService: context.read<ApiService>()),
            ),
            BlocProvider(
              create: (context) => MenuBloc(api: MenuApi(context.read<AuthService>())),
            )
          ],
          child: BerekeApp(),
      ),
    ),
  );
}

class BerekeApp extends StatelessWidget {
  const BerekeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Product App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: SplashPage(),
      routes: {
        '/login': (_) => const LoginPage(),
        '/menu': (_) => const MenuPage(),
        '/scanner': (_) => const BarcodeScannerPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/addProduct') {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (_) => ProductFormPage(productId: args['productId']),
          );
        }
        return null;
      },
    );
  }
}
