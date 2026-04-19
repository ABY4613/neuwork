import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'controllers/job_controller.dart';
import 'controllers/booking_controller.dart';
import 'views/jobseeker/screens/main_shell.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => JobController()..fetchJobs()),
        ChangeNotifierProvider(create: (_) => BookingController()),
      ],
      child: const NeuworkApp(),
    ),
  );
}

class NeuworkApp extends StatelessWidget {
  const NeuworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Neuwork',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainShell(),
    );
  }
}
