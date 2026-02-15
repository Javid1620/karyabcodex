import 'package:flutter_test/flutter_test.dart';
import 'package:karyab/models/job_model.dart';
import 'package:karyab/models/user_model.dart';

void main() {
  group('Model serialization', () {
    test('UserModel fromJson/toJson works', () {
      final user = UserModel.fromJson({
        'id': '1',
        'email': 'seeker@karyab.com',
        'name': 'Ayan',
        'role': 'seeker',
      });

      expect(user.role, UserRole.seeker);
      expect(user.toJson()['email'], 'seeker@karyab.com');
    });

    test('JobModel fromJson handles defaults', () {
      final job = JobModel.fromJson({
        'id': '2',
        'title': 'Flutter Engineer',
        'company': 'Tech Co',
        'description': 'Build apps',
      });

      expect(job.category, 'General');
      expect(job.location, 'Remote');
    });
  });
}
