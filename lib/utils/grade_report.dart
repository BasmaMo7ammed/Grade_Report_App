import '../models/student.dart';

class GradeReport {
  // Minimum grade required to pass
  static const double passingGrade = 50.0;

  // Total number of students
  static int getTotalStudents(List<Student> students) {
    return students.length;
  }

  // Number of students who passed
  static int getPassedStudents(List<Student> students) {
    return students
        .where((student) => student.grade >= passingGrade)
        .length;
  }

  // Highest grade
  static double getHighestGrade(List<Student> students) {
    if (students.isEmpty) return 0.0;

    double highest = students.first.grade;

    for (final student in students) {
      if (student.grade > highest) {
        highest = student.grade;
      }
    }

    return highest;
  }

  // Average grade
  static double getAverageGrade(List<Student> students) {
    if (students.isEmpty) return 0.0;

    double total = 0.0;

    for (final student in students) {
      total += student.grade;
    }

    return total / students.length;
  }

  // Success percentage
  static double getSuccessPercentage(List<Student> students) {
    if (students.isEmpty) return 0.0;

    final passed = getPassedStudents(students);

    return (passed / students.length) * 100;
  }
}
