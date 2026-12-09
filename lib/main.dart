import 'package:flutter/material.dart';

import 'screens/grade_report_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const GradeReportApp());
}

class GradeReportApp extends StatelessWidget {
  const GradeReportApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grade Report',
      theme: AppTheme.lightTheme,
      home: const GradeReportScreen(),
    );
  }
}
