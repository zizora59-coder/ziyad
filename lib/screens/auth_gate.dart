import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/app_state.dart';
import 'auth_screen.dart';
import 'home_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthed = context.watch<AppState>().isAuthenticated;

    if (isAuthed) {
      return const HomeScreen();
    }

    return const AuthScreen();
  }
}
