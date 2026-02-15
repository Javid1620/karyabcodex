import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:karyab/services/api_service.dart';

void main() {
  group('ApiService', () {
    test('login parses user', () async {
      final client = MockClient((request) async {
        expect(request.url.path, '/api/login');
        return http.Response(
          jsonEncode({
            'id': 'u1',
            'email': 'demo@karyab.com',
            'name': 'Demo User',
            'role': 'seeker',
          }),
          200,
        );
      });

      final service = ApiService(client: client, baseUrl: 'https://example.com/api');
      final user = await service.login('demo@karyab.com', 'password');

      expect(user.email, 'demo@karyab.com');
    });

    test('getJobs returns list', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode([
            {
              'id': 'j1',
              'title': 'Backend Developer',
              'company': 'Karyab Labs',
              'description': 'Develop APIs',
              'category': 'Engineering',
              'location': 'Kabul',
              'salary': 1200,
            }
          ]),
          200,
        );
      });

      final service = ApiService(client: client, baseUrl: 'https://example.com/api');
      final jobs = await service.getJobs();
      expect(jobs, hasLength(1));
      expect(jobs.first.title, 'Backend Developer');
    });
  });
}
