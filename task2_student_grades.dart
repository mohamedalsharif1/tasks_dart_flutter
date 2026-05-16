import 'dart:io';

void main() {
  List<String> names = [];
  List<List<double>> gradesMatrix = [];

  // Step 1: Ask for number of students
  int numStudents = 0;
  while (true) {
    try {
      print('Enter number of students:');
      String? input = stdin.readLineSync();
      numStudents = int.parse(input!.trim());
      if (numStudents <= 0) {
        print('Error: Number must be greater than 0');
        continue;
      }
      break;
    } catch (e) {
      print('Error: Invalid input. Please enter a valid number.');
    }
  }

  // Step 2: Collect data for each student
  for (int i = 0; i < numStudents; i++) {
    print('\n--- Student ${i + 1} ---');

    // Ask for name
    print('Enter student name:');
    String name = stdin.readLineSync()!.trim();
    names.add(name);

    // Ask for number of subjects
    int numSubjects = 0;
    while (true) {
      try {
        print('Enter number of subjects for $name:');
        String? input = stdin.readLineSync();
        numSubjects = int.parse(input!.trim());
        if (numSubjects <= 0) {
          print('Error: Number must be greater than 0');
          continue;
        }
        break;
      } catch (e) {
        print('Error: Invalid input. Please enter a valid number.');
      }
    }

    // Collect grades
    List<double> studentGrades = [];
    for (int j = 0; j < numSubjects; j++) {
      while (true) {
        try {
          print('Enter grade for subject ${j + 1}:');
          String? input = stdin.readLineSync();
          double grade = double.parse(input!.trim());
          if (grade < 0 || grade > 100) {
            print('Error: Grade must be between 0 and 100');
            continue;
          }
          studentGrades.add(grade);
          break;
        } catch (e) {
          print('Error: Invalid input. Please enter a valid grade.');
        }
      }
    }

    gradesMatrix.add(studentGrades);
  }

  // Step 4: Infinite loop menu
  while (true) {
    print('\n========== MENU ==========');
    print('1. Show All Results');
    print('2. Search Student');
    print('3. Exit');
    print('Choose an option:');

    String? choice = stdin.readLineSync();

    if (choice == '1') {
      // Show all results
      print('\n===== ALL RESULTS =====');
      for (int i = 0; i < names.length; i++) {
        double sum = 0;
        for (double g in gradesMatrix[i]) {
          sum += g;
        }
        double avg = sum / gradesMatrix[i].length;

        // Round to 2 decimals
        double avgRounded = double.parse(avg.toStringAsFixed(2));

        // Letter grade
        String letterGrade;
        if (avg >= 85) {
          letterGrade = 'A';
        } else if (avg >= 70) {
          letterGrade = 'B';
        } else if (avg >= 60) {
          letterGrade = 'C';
        } else {
          letterGrade = 'F';
        }

        print('Name: ${names[i].toUpperCase()}');
        print('Average: $avgRounded');
        print('Letter Grade: $letterGrade');
        print('-------------------------');
      }
    } else if (choice == '2') {
      // Search student
      print('Enter student name to search:');
      String? searchName = stdin.readLineSync();
      searchName = searchName!.trim().toLowerCase();

      bool found = false;
      for (int i = 0; i < names.length; i++) {
        if (names[i].toLowerCase() == searchName) {
          double sum = 0;
          for (double g in gradesMatrix[i]) {
            sum += g;
          }
          double avg = sum / gradesMatrix[i].length;
          int avgRounded = avg.round();

          print('\nStudent: ${names[i]}');
          print('Average Grade (rounded): $avgRounded');
          found = true;
          break;
        }
      }

      if (!found) {
        print('Student not found!');
      }
    } else if (choice == '3') {
      print('Goodbye!');
      break;
    } else {
      print('Error: Invalid option. Please choose 1, 2, or 3.');
    }
  }
}
