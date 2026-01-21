import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'services/app_state.dart';
import 'screens/auth_gate.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MawhibaApp());
}

class MawhibaApp extends StatelessWidget {
  const MawhibaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppState()),
      ],
      child: MaterialApp(
        title: 'Mawhiba',
        theme: ThemeData(
          brightness: Brightness.dark,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF7B2FF7),
            brightness: Brightness.dark,
            secondary: const Color(0xFFFFD56A),
          ),
          scaffoldBackgroundColor: const Color(0xFF0B0B0F),
          useMaterial3: true,
        ),
        routes: {
          '/': (_) => const AuthGate(),
          '/home': (_) => const HomeScreen(),
        },
      ),
    );
  }
}
