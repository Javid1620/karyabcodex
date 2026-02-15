import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/job_provider.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

class EmployerDashboardScreen extends StatefulWidget {
  const EmployerDashboardScreen({super.key});

  @override
  State<EmployerDashboardScreen> createState() => _EmployerDashboardScreenState();
}

class _EmployerDashboardScreenState extends State<EmployerDashboardScreen> {
  final _titleController = TextEditingController();
  final _companyController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _categoryController = TextEditingController();
  final _locationController = TextEditingController();
  final _salaryController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _companyController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  Future<void> _postJob() async {
    await context.read<JobProvider>().addJob({
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'title': _titleController.text.trim(),
      'company': _companyController.text.trim(),
      'description': _descriptionController.text.trim(),
      'category': _categoryController.text.trim(),
      'location': _locationController.text.trim(),
      'salary': double.tryParse(_salaryController.text) ?? 0,
      'isOwner': true,
    });
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Job posted successfully')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employer Dashboard')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AppTextField(controller: _titleController, label: 'Job title'),
            const SizedBox(height: 10),
            AppTextField(controller: _companyController, label: 'Company name'),
            const SizedBox(height: 10),
            AppTextField(controller: _descriptionController, label: 'Description'),
            const SizedBox(height: 10),
            AppTextField(controller: _categoryController, label: 'Category'),
            const SizedBox(height: 10),
            AppTextField(controller: _locationController, label: 'Location'),
            const SizedBox(height: 10),
            AppTextField(
              controller: _salaryController,
              label: 'Salary',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 14),
            PrimaryButton(label: 'Post Job', onPressed: _postJob),
          ],
        ),
      ),
    );
  }
}
