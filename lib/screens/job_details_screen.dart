import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/job_model.dart';
import '../models/user_model.dart';
import '../providers/auth_provider.dart';
import '../providers/job_provider.dart';

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({super.key, required this.job});

  final JobModel job;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final jobs = context.read<JobProvider>();
    final role = auth.user?.role ?? UserRole.seeker;

    return Scaffold(
      appBar: AppBar(title: const Text('Job Details')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job.title, style: Theme.of(context).textTheme.headlineSmall),
            Text(job.company, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Text('Category: ${job.category}'),
            Text('Location: ${job.location}'),
            Text('Salary: ${job.salary.toStringAsFixed(0)}'),
            const SizedBox(height: 12),
            Text(job.description),
            const Spacer(),
            if (role == UserRole.seeker)
              ElevatedButton(
                onPressed: () async {
                  await jobs.applyToJob(job.id);
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Application submitted successfully.')),
                  );
                },
                child: const Text('Apply'),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Open edit job flow.')),
                        );
                      },
                      child: const Text('Edit'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        jobs.deleteJob(job.id, role);
                        Navigator.of(context).pop();
                      },
                      child: const Text('Delete'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
