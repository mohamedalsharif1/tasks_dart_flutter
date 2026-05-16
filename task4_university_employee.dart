// ==========================================
// Task_4 : University Employee System
// ==========================================

// 1. Class Person
class Person {
  String name;
  int _age; // private for getter/setter

  // Constructor
  Person(this.name, this._age);

  // Getter for age
  int get age => _age;

  // Setter for age
  set age(int value) {
    if (value > 0) {
      _age = value;
    } else {
      print('Error: Age must be positive');
    }
  }

  // 2. Static variable
  static String universityName = 'Sohag University';
}

// 3. Class Employee extends Person
class Employee extends Person {
  double salary;

  // Super constructor to initialize name and age
  Employee(String name, int age, this.salary) : super(name, age);

  // showInfo function
  void showInfo() {
    print('Name: $name');
    print('Age: $age');
    print('Salary: ${salary.toInt()}');
  }
}

// 4. Abstract Class Skills
abstract class Skills {
  void programming();
  void communication();
}

// 5. Class Developer extends Employee + implements Skills
class Developer extends Employee implements Skills {
  // 6. Use this inside constructor to assign variables
  Developer(String name, int age, double salary)
      : super(name, age, salary);

  // Override programming
  @override
  void programming() {
    print('Programming skill: Dart developer');
  }

  // Override communication
  @override
  void communication() {
    print('Communication skill: Good team communication');
  }
}

void main() {
  // 7. Create object from Developer
  Developer dev = Developer('Ahmed', 25, 8000);

  // Print static university name
  print('University: ${Person.universityName}');

  // Call showInfo
  dev.showInfo();

  // Call programming and communication
  dev.programming();
  dev.communication();
}
