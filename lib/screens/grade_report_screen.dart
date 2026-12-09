import 'package:flutter/material.dart';

import '../data/students_data.dart';
import '../theme/app_theme.dart';
import '../utils/grade_report.dart';
import '../widgets/stat_card.dart';
import '../widgets/student_card.dart';

class GradeReportScreen extends StatelessWidget {
  const GradeReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final total = GradeReport.getTotalStudents(students);
    final passed = GradeReport.getPassedStudents(students);
    final highest = GradeReport.getHighestGrade(students);
    final average = GradeReport.getAverageGrade(students);
    final successRate =
        GradeReport.getSuccessPercentage(students);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Grade Report',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.mint,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.school_rounded,
              color: AppColors.primary,
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome section
              const Text(
                'Academic Overview',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Here is the students performance summary.',
                style: TextStyle(
                  color: AppColors.textLight,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 24),

              // Statistics cards
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.25,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  StatCard(
                    title: 'Total Students',
                    value: '$total',
                    icon: Icons.people_alt_rounded,
                    iconColor: AppColors.primary,
                  ),

                  StatCard(
                    title: 'Passed Students',
                    value: '$passed',
                    icon: Icons.check_circle_rounded,
                    iconColor: AppColors.secondary,
                  ),

                  StatCard(
                    title: 'Highest Grade',
                    value: highest.toStringAsFixed(1),
                    icon: Icons.emoji_events_rounded,
                    iconColor: AppColors.coral,
                  ),

                  StatCard(
                    title: 'Average Grade',
                    value: average.toStringAsFixed(1),
                    icon: Icons.analytics_rounded,
                    iconColor: Colors.orange,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Success rate section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Class Success Rate',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Text(
                          '${successRate.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Spacer(),

                        const Icon(
                          Icons.trending_up_rounded,
                          color: AppColors.mint,
                          size: 28,
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: successRate / 100,
                        minHeight: 8,
                        backgroundColor: Colors.white24,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(
                          AppColors.mint,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Students list
              Row(
                children: [
                  const Text(
                    'Students',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    '$total students',
                    style: const TextStyle(
                      color: AppColors.textLight,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              ListView.separated(
                itemCount: students.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return StudentCard(
                    student: students[index],
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
