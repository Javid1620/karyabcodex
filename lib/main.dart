import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/job_provider.dart';
import 'screens/auth_screen.dart';
import 'screens/home_shell_screen.dart';
import 'services/api_service.dart';

void main() {
  runApp(const KaryabApp());
}

class KaryabApp extends StatelessWidget {
  const KaryabApp({super.key});

  @override
  Widget build(BuildContext context) {
    final apiService = ApiService();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider(apiService)),
        ChangeNotifierProvider(create: (_) => JobProvider(apiService)),
      ],
      child: MaterialApp(
        title: 'Karyab',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          useMaterial3: true,
        ),
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            if (auth.isAuthenticated) {
              return const HomeShellScreen();
            }
            return const AuthScreen();
          },
        ),
      ),
    );
  }
}
