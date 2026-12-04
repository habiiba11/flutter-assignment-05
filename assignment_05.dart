import 'dart:math' as math;

class GeometricObject {
  String color;
  bool filled;
  GeometricObject({this.color = 'white', this.filled = false});
  @override
  String toString() => 'GeometricObject: color = $color, filled = $filled';
}

class Triangle extends GeometricObject {
  final double side1, side2, side3;
  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    super.color,
    super.filled,
  }) {
    if (!side1.isFinite ||
        !side2.isFinite ||
        !side3.isFinite ||
        side1 <= 0 ||
        side2 <= 0 ||
        side3 <= 0 ||
        side1 + side2 <= side3 ||
        side1 + side3 <= side2 ||
        side2 + side3 <= side1) {
      throw ArgumentError('Sides must form a nondegenerate triangle');
    }
  }
  double getPerimeter() => side1 + side2 + side3;
  double getArea() {

    final s = getPerimeter() / 2;
    return math.sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  @override
  String toString() =>
      'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
}

class Rectangle extends GeometricObject {
  final double height, width;
  Rectangle({this.height = 1.0, this.width = 1.0, super.color, super.filled}) {
    if (!height.isFinite || !width.isFinite || height <= 0 || width <= 0)
      throw ArgumentError('Dimensions must be finite and positive');
  }
  double getArea() => height * width;
  double getPerimeter() => 2 * (height + width);
  @override
  String toString() => 'Rectangle: height = $height, width = $width';
}

class Person {
  String name, address;
  Person(this.name, this.address);
  @override
  String toString() => '$name($address)';
}

class Student extends Person {

  final List<String> _courses = [];
  final List<int> _grades = [];
  Student(super.name, super.address);
  int get numCourses => _courses.length;
  List<String> get courses => List.unmodifiable(_courses);
  List<int> get grades => List.unmodifiable(_grades);
  void addCourseGrade(String course, int grade) {

    _courses.add(course);
    _grades.add(grade);
  }

  void printGrades() {
    for (var i = 0; i < numCourses; i++) {
      print('${_courses[i]}: ${_grades[i]}');
    }
  }

  double getAverageGrades() {
    if (_grades.isEmpty) throw StateError('Student has no grades');
    var total = 0;
    for (final grade in _grades) {
      total += grade;
    }
    return total / _grades.length;
  }

  @override
  String toString() => 'Student: ${super.toString()}';
}

class Teacher extends Person {
  final List<String> _courses = [];
  Teacher(super.name, super.address);
  int get numCourses => _courses.length;
  List<String> get courses => List.unmodifiable(_courses);
  bool addCourse(String course) {
    if (_courses.contains(course)) return false;
    _courses.add(course);
    return true;
  }

  bool removeCourse(String course) => _courses.remove(course);
  @override
  String toString() => 'Teacher: ${super.toString()}';
}

abstract class Shape {
  String color;
  Shape(this.color);
  double getArea();
  @override
  String toString();
}

class Q3Rectangle extends Shape {
  final int length, width;
  Q3Rectangle(this.length, this.width, {String color = 'white'})
    : super(color) {
    if (length <= 0 || width <= 0)
      throw ArgumentError('Dimensions must be positive');
  }
  @override
  double getArea() => (length * width).toDouble();
  @override
  String toString() =>
      'Rectangle: length = $length, width = $width, color = $color';
}

class Q3Triangle extends Shape {
  final int base, height;
  Q3Triangle(this.base, this.height, {String color = 'white'}) : super(color) {
    if (base <= 0 || height <= 0)
      throw ArgumentError('Dimensions must be positive');
  }
  @override
  double getArea() => base * height / 2;
  @override
  String toString() =>
      'Triangle: base = $base, height = $height, color = $color';
}

void check(bool ok) {
  if (!ok) throw StateError('Self-test failed');
}

void selfTest() {
  final g = GeometricObject();
  check(g.color == 'white' && !g.filled);
  final t = Triangle(side1: 3, side2: 4, side3: 5, color: 'red', filled: true);
  check(
    (t.getArea() - 6).abs() < 1e-10 &&
        t.getPerimeter() == 12 &&
        t.color == 'red' &&
        t.filled,
  );
  check(Triangle().getPerimeter() == 3);
  final r = Rectangle(height: 2, width: 3);
  check(
    r.getArea() == 6 && r.getPerimeter() == 10 && Rectangle().getArea() == 1,
  );
  var rejected = false;
  try {
    Triangle(side1: 1, side2: 2, side3: 3);
  } on ArgumentError {
    rejected = true;
  }
  check(rejected);
  final s = Student('Demo Student', 'Cairo');
  s.addCourseGrade('Dart', 80);
  s.addCourseGrade('OOP', 100);
  check(
    s.numCourses == 2 &&
        s.getAverageGrades() == 90 &&
        s.toString() == 'Student: Demo Student(Cairo)',
  );
  final teacher = Teacher('Demo Teacher', 'Cairo');
  check(
    teacher.addCourse('Dart') &&
        !teacher.addCourse('Dart') &&
        teacher.numCourses == 1,
  );
  check(
    !teacher.removeCourse('Flutter') &&
        teacher.removeCourse('Dart') &&
        teacher.numCourses == 0,
  );
  final shapes = <Shape>[Q3Rectangle(4, 3), Q3Triangle(4, 3)];
  check(shapes[0].getArea() == 12 && shapes[1].getArea() == 6);
  print('Assignment 5 self-tests passed');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    selfTest();
    return;
  }
  print('Q1: geometry');
  final triangle = Triangle(
    side1: 3,
    side2: 4,
    side3: 5,
    color: 'blue',
    filled: true,
  );
  final rectangle = Rectangle(width: 5, height: 2, color: 'green');
  print(
    '$triangle\nArea: ${triangle.getArea()}, perimeter: ${triangle.getPerimeter()}',
  );
  print(
    '$rectangle\nArea: ${rectangle.getArea()}, perimeter: ${rectangle.getPerimeter()}',
  );
  print('\nQ2: school');
  final student = Student('Demo Student', 'Cairo');
  student.addCourseGrade('Dart', 80);
  student.addCourseGrade('OOP', 90);
  print(student);
  student.printGrades();
  print('Average: ${student.getAverageGrades()}');
  final teacher = Teacher('Demo Teacher', 'Cairo');
  print(teacher);
  print('First add: ${teacher.addCourse('Dart')}');
  print('Duplicate add: ${teacher.addCourse('Dart')}');
  print('Remove absent: ${teacher.removeCourse('Flutter')}');
  print('Remove present: ${teacher.removeCourse('Dart')}');
  print('\nQ3: polymorphism');
  for (final shape in <Shape>[Q3Rectangle(4, 3), Q3Triangle(4, 3)]) {
    print('$shape, area = ${shape.getArea()}');
  }
}
