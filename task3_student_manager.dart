// ==========================================
// Task_3 : Manage Students
// ==========================================

// ---- Part 1: Manage Student Names ----

// 1. Set to store student names (no duplicates)
Set<String> students = {'Ahmed', 'Sara', 'Mohamed'};

// 2. Function addStudent - required parameter
void addStudent(String name) {
  students.add(name);
  print('Added: $name');
}

// 3. Function printStudents - recursively using list
void printStudents(List<String> list, int index) {
  // Base case
  if (index >= list.length) return;

  print('Student: ${list[index]}');

  // Recursive case
  printStudents(list, index + 1);
}

// ---- Part 2: Manage Student Courses ----

// Map: student name => Map of course => grade
Map<String, Map<String, double>> studentCourses = {};

// Function addCourse: required(name, course), optional(grade default=0)
void addCourse(String studentName, String courseName, [double grade = 0]) {
  if (!studentCourses.containsKey(studentName)) {
    studentCourses[studentName] = {};
  }
  studentCourses[studentName]![courseName] = grade;
  print('Added course "$courseName" for $studentName with grade $grade');
}

// Function averageGrade using HOF + lambda
double averageGrade(String studentName) {
  if (!studentCourses.containsKey(studentName)) return 0;

  List<double> grades = studentCourses[studentName]!.values.toList();

  // Higher Order Function: fold with lambda
  double total = grades.fold(0, (sum, grade) => sum + grade);

  return total / grades.length;
}

void main() {
  print('========== PART 1: Student Names ==========\n');

  // Add students
  addStudent('Ali');
  addStudent('Ahmed'); // duplicate - won't be added (Set)
  addStudent('Nour');

  print('\n--- Print students recursively ---');
  // 3. Recursion to print
  printStudents(students.toList(), 0);

  print('\n--- Print with lambda + forEach ---');
  // 4. Lambda with forEach
  students.forEach((name) => print('>> $name'));

  // 5. Spread operator to merge sets
  Set<String> newStudents = {'Layla', 'Omar', 'Yara'};
  Set<String> allStudents = {...students, ...newStudents};

  print('\n--- All students after spread merge ---');
  allStudents.forEach((name) => print('>> $name'));

  print('\n\n========== PART 2: Student Courses ==========\n');

  // Add courses with grades
  addCourse('Ahmed', 'Dart',      95);
  addCourse('Ahmed', 'Flutter',   88);
  addCourse('Ahmed', 'Math');         // default grade = 0
  addCourse('Sara',  'Dart',      78);
  addCourse('Sara',  'Flutter',   90);

  print('\n--- Average Grades ---');
  // averageGrade using HOF + lambda
  double ahmedAvg = averageGrade('Ahmed');
  double saraAvg  = averageGrade('Sara');

  print('Ahmed average: ${ahmedAvg.toStringAsFixed(2)}');
  print('Sara average:  ${saraAvg.toStringAsFixed(2)}');
}
