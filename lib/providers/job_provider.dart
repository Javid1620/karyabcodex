import 'package:flutter/material.dart';

import '../models/job_model.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class JobProvider extends ChangeNotifier {
  JobProvider(this._apiService);

  final ApiService _apiService;

  final List<JobModel> _jobs = [];
  final Set<String> _favourites = {};

  bool isLoading = false;
  String? error;

  List<JobModel> get jobs => List.unmodifiable(_jobs);
  List<JobModel> get favourites =>
      _jobs.where((job) => _favourites.contains(job.id)).toList();

  Future<void> loadJobs({
    String? query,
    String? category,
    String? location,
    double? minSalary,
    double? maxSalary,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final data = await _apiService.getJobs(
        query: query,
        category: category,
        location: location,
        minSalary: minSalary,
        maxSalary: maxSalary,
      );
      _jobs
        ..clear()
        ..addAll(data);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addJob(Map<String, dynamic> payload) async {
    try {
      final newJob = await _apiService.postJob(payload);
      _jobs.insert(0, newJob);
      notifyListeners();
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void> applyToJob(String jobId) async {
    try {
      await _apiService.applyJob(jobId);
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  Future<void> toggleFavourite(String jobId) async {
    if (_favourites.contains(jobId)) {
      _favourites.remove(jobId);
    } else {
      _favourites.add(jobId);
    }
    notifyListeners();

    try {
      await _apiService.favouriteJob(jobId);
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }

  bool isFavourite(String jobId) => _favourites.contains(jobId);

  void deleteJob(String jobId, UserRole role) {
    if (role != UserRole.employer) return;
    _jobs.removeWhere((job) => job.id == jobId);
    notifyListeners();
  }
}
