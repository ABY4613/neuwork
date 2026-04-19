import 'package:flutter/material.dart';
import '../models/job_model.dart';

class JobController extends ChangeNotifier {
  List<JobModel> _jobs = [];
  bool _isLoading = false;

  List<JobModel> get jobs => _jobs;
  bool get isLoading => _isLoading;

  // Mock data for initial implementation
  void fetchJobs() async {
    _isLoading = true;
    notifyListeners();

    // Simulating network delay
    await Future.delayed(const Duration(seconds: 1));

    _jobs = [
      JobModel(
        id: '1',
        title: 'Senior UX Designer',
        companyName: 'Neuwork Tech',
        companyLogo: 'https://ui-avatars.com/api/?name=Neuwork&background=6366F1&color=fff',
        location: 'Remote',
        salary: 4500,
        category: JobCategory.design,
        description: 'Join our team to build the future of work booking apps.',
        availableDays: [
          DateTime.now().add(const Duration(days: 1)),
          DateTime.now().add(const Duration(days: 2)),
          DateTime.now().add(const Duration(days: 5)),
        ],
        postedBy: 'admin_1',
      ),
      JobModel(
        id: '2',
        title: 'Flutter Developer',
        companyName: 'AppFactory',
        companyLogo: 'https://ui-avatars.com/api/?name=AppFactory&background=10B981&color=fff',
        location: 'New York, USA',
        salary: 5000,
        category: JobCategory.tech,
        description: 'Building high-performance mobile applications.',
        availableDays: [
          DateTime.now().add(const Duration(days: 1)),
          DateTime.now().add(const Duration(days: 3)),
        ],
        postedBy: 'admin_2',
      ),
      JobModel(
        id: '3',
        title: 'Marketing Specialist',
        companyName: 'GrowthX',
        companyLogo: 'https://ui-avatars.com/api/?name=GrowthX&background=F59E0B&color=fff',
        location: 'London, UK',
        salary: 3800,
        category: JobCategory.marketing,
        description: 'Manage our global marketing campaigns.',
        availableDays: [
          DateTime.now().add(const Duration(days: 4)),
        ],
        postedBy: 'admin_1',
      ),
    ];

    _isLoading = false;
    notifyListeners();
  }

  List<JobModel> getJobsByCategory(JobCategory category) {
    return _jobs.where((job) => job.category == category).toList();
  }
}
