import 'package:flutter/material.dart';
import 'package:lab_2_mis/screens/category_screen.dart';
import 'package:lab_2_mis/screens/login_screen.dart';
import 'package:lab_2_mis/services/auth_service.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({Key? key}) : super(key: key);

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return CategoriesScreen();
        } else {
          return const LoginPage();
        }
      },
    );
  }
}
