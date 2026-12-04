import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject([this.color = 'white', this.filled = false]);

  String toString() {
    return 'GeometricObject: color = $color, filled = $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle(this.side1, this.side2, this.side3,
      [String color = 'white', bool filled = false])
      : super(color, filled);

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  double getArea() {
    double s = getPerimeter() / 2;
    return sqrt(s * (s - side1) * (s - side2) * (s - side3));
  }

  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle(this.height, this.width,
      [String color = 'white', bool filled = false])
      : super(color, filled);

  double getArea() {
    return height * width;
  }

  double getPerimeter() {
    return 2 * (height + width);
  }

  String toString() {
    return 'Rectangle: height = $height, width = $width';
  }
}

class Person {
  String name;
  String address;

  Person(this.name, this.address);

  String toString() {
    return '$name($address)';
  }
}

class Student extends Person {
  List<String> courses = [];
  List<int> grades = [];

  Student(String name, String address) : super(name, address);

  void addCourseGrade(String course, int grade) {
    courses.add(course);
    grades.add(grade);
  }

  void printGrades() {
    for (int i = 0; i < courses.length; i++) {
      print('${courses[i]}: ${grades[i]}');
    }
  }

  double getAverageGrades() {
    int total = 0;
    for (int i = 0; i < grades.length; i++) {
      total += grades[i];
    }
    return total / grades.length;
  }

  String toString() {
    return 'Student: ${super.toString()}';
  }
}

class Teacher extends Person {
  List<String> courses = [];

  Teacher(String name, String address) : super(name, address);

  bool addCourse(String course) {
    if (courses.contains(course)) {
      return false;
    }
    courses.add(course);
    return true;
  }

  bool removeCourse(String course) {
    return courses.remove(course);
  }

  String toString() {
    return 'Teacher: ${super.toString()}';
  }
}

abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();
}

class Q3Rectangle extends Shape {
  int length;
  int width;

  Q3Rectangle(this.length, this.width, [String color = 'white'])
      : super(color);

  double getArea() {
    return (length * width).toDouble();
  }

  String toString() {
    return 'Rectangle: length = $length, width = $width, color = $color';
  }
}

class Q3Triangle extends Shape {
  int base;
  int height;

  Q3Triangle(this.base, this.height, [String color = 'white']) : super(color);

  double getArea() {
    return base * height / 2;
  }

  String toString() {
    return 'Triangle: base = $base, height = $height, color = $color';
  }
}

void main() {
  print('Q1: geometry');
  Triangle triangle = Triangle(3, 4, 5, 'blue', true);
  Rectangle rectangle = Rectangle(2, 5, 'green');
  print(triangle);
  print('Area: ${triangle.getArea()}, perimeter: ${triangle.getPerimeter()}');
  print(rectangle);
  print('Area: ${rectangle.getArea()}, perimeter: ${rectangle.getPerimeter()}');

  print('');
  print('Q2: school');
  Student student = Student('Demo Student', 'Cairo');
  student.addCourseGrade('Dart', 80);
  student.addCourseGrade('OOP', 90);
  print(student);
  student.printGrades();
  print('Average: ${student.getAverageGrades()}');
  Teacher teacher = Teacher('Demo Teacher', 'Cairo');
  print(teacher);
  print('First add: ${teacher.addCourse('Dart')}');
  print('Duplicate add: ${teacher.addCourse('Dart')}');
  print('Remove absent: ${teacher.removeCourse('Flutter')}');
  print('Remove present: ${teacher.removeCourse('Dart')}');

  print('');
  print('Q3: polymorphism');
  List<Shape> shapes = [Q3Rectangle(4, 3), Q3Triangle(4, 3)];
  for (int i = 0; i < shapes.length; i++) {
    print('${shapes[i]}, area = ${shapes[i].getArea()}');
  }
}
