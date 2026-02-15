import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/job_model.dart';
import '../models/user_model.dart';

class ApiService {
  ApiService({http.Client? client, this.baseUrl = 'https://example.com/api'})
      : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'email': email, 'password': password}),
      );
      _ensureSuccess(response);
      return UserModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<UserModel> signup(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/signup'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'role': role.name,
        }),
      );
      _ensureSuccess(response);
      return UserModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Signup failed: $e');
    }
  }

  Future<List<JobModel>> getJobs({
    String? query,
    String? category,
    String? location,
    double? minSalary,
    double? maxSalary,
  }) async {
    try {
      final response = await _client.get(
        Uri.parse('$baseUrl/jobs').replace(queryParameters: {
          if (query != null && query.isNotEmpty) 'q': query,
          if (category != null && category.isNotEmpty) 'category': category,
          if (location != null && location.isNotEmpty) 'location': location,
          if (minSalary != null) 'minSalary': minSalary.toString(),
          if (maxSalary != null) 'maxSalary': maxSalary.toString(),
        }),
      );
      _ensureSuccess(response);
      final list = jsonDecode(response.body) as List<dynamic>;
      return list.map((item) => JobModel.fromJson(item as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Fetching jobs failed: $e');
    }
  }

  Future<JobModel> postJob(Map<String, dynamic> payload) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl/jobs'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );
      _ensureSuccess(response);
      return JobModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Post job failed: $e');
    }
  }

  Future<void> applyJob(String jobId) async {
    try {
      final response = await _client.post(Uri.parse('$baseUrl/jobs/$jobId/apply'));
      _ensureSuccess(response);
    } catch (e) {
      throw Exception('Apply failed: $e');
    }
  }

  Future<void> favouriteJob(String jobId) async {
    try {
      final response = await _client.post(Uri.parse('$baseUrl/jobs/$jobId/favourite'));
      _ensureSuccess(response);
    } catch (e) {
      throw Exception('Favourite failed: $e');
    }
  }

  Future<UserModel> getProfile() async {
    try {
      final response = await _client.get(Uri.parse('$baseUrl/profile'));
      _ensureSuccess(response);
      return UserModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Profile failed: $e');
    }
  }

  void _ensureSuccess(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('API error: ${response.statusCode} ${response.body}');
    }
  }
}
