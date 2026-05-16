import 'dart:math';

void main() {
  // Generate random degree from 0 to 100
  Random random = Random();
  int degree = random.nextInt(101); // 0 to 100

  print('Degree: $degree');

  // Convert degree to grade using nested if statements
  String grade;

  if (degree >= 95) {
    grade = '+A';
  } else if (degree >= 90) {
    grade = '-A';
  } else if (degree >= 85) {
    grade = '+B';
  } else if (degree >= 80) {
    grade = '-B';
  } else if (degree >= 75) {
    grade = '+C';
  } else if (degree >= 70) {
    grade = '-C';
  } else if (degree >= 65) {
    grade = '+D';
  } else if (degree >= 60) {
    grade = '-D';
  } else {
    grade = 'F';
  }

  print('Grade: $grade');
}
