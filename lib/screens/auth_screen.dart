import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLogin = true;
  UserRole _role = UserRole.seeker;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final auth = context.read<AuthProvider>();
    final success = _isLogin
        ? await auth.login(_emailController.text.trim(), _passwordController.text)
        : await auth.signup(
            _nameController.text.trim(),
            _emailController.text.trim(),
            _passwordController.text,
            _role,
          );

    if (!mounted) return;
    if (!success && auth.error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(auth.error!)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              children: [
                Text(
                  _isLogin ? 'Welcome Back to Karyab' : 'Create a Karyab account',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 20),
                if (!_isLogin) ...[
                  AppTextField(controller: _nameController, label: 'Full name'),
                  const SizedBox(height: 12),
                ],
                AppTextField(controller: _emailController, label: 'Email'),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _passwordController,
                  label: 'Password',
                  obscureText: true,
                ),
                if (!_isLogin) ...[
                  const SizedBox(height: 12),
                  DropdownButtonFormField<UserRole>(
                    value: _role,
                    decoration: const InputDecoration(
                      labelText: 'Role',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: UserRole.seeker, child: Text('Job Seeker')),
                      DropdownMenuItem(value: UserRole.employer, child: Text('Employer')),
                    ],
                    onChanged: (value) => setState(() => _role = value ?? UserRole.seeker),
                  ),
                ],
                const SizedBox(height: 18),
                PrimaryButton(
                  label: _isLogin ? 'Login' : 'Sign up',
                  loading: auth.isLoading,
                  onPressed: _submit,
                ),
                TextButton(
                  onPressed: () => setState(() => _isLogin = !_isLogin),
                  child: Text(
                    _isLogin
                        ? 'Need an account? Sign up'
                        : 'Already have an account? Login',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
