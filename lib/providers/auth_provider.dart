import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._apiService);

  final ApiService _apiService;

  UserModel? user;
  bool isLoading = false;
  String? error;

  bool get isAuthenticated => user != null;

  Future<bool> login(String email, String password) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      user = await _apiService.login(email, password);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signup(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      user = await _apiService.signup(name, email, password, role);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshProfile() async {
    if (user == null) return;
    try {
      user = await _apiService.getProfile();
      notifyListeners();
    } catch (_) {
      // ignore profile refresh errors for now
    }
  }

  void updateName(String name) {
    if (user == null) return;
    user = UserModel(id: user!.id, email: user!.email, name: name, role: user!.role);
    notifyListeners();
  }

  void logout() {
    user = null;
    notifyListeners();
  }
}
