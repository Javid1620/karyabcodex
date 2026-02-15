import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:karyab/models/user_model.dart';
import 'package:karyab/providers/auth_provider.dart';
import 'package:karyab/providers/job_provider.dart';
import 'package:karyab/screens/auth_screen.dart';
import 'package:karyab/screens/home_shell_screen.dart';
import 'package:karyab/services/api_service.dart';

class _FakeApiService extends ApiService {
  _FakeApiService() : super(baseUrl: 'https://fake.local');

  @override
  Future<UserModel> login(String email, String password) async {
    return const UserModel(
      id: '1',
      email: 'user@karyab.com',
      name: 'User',
      role: UserRole.seeker,
    );
  }
}

void main() {
  testWidgets('Auth screen renders form fields', (tester) async {
    final api = _FakeApiService();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider(api)),
          ChangeNotifierProvider(create: (_) => JobProvider(api)),
        ],
        child: const MaterialApp(home: AuthScreen()),
      ),
    );

    expect(find.text('Login'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('Home shell shows bottom navigation tabs', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: HomeShellScreen()));

    expect(find.text('Jobs'), findsOneWidget);
    expect(find.text('Favourites'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
