
void main() {
  // PART 1: VARIABLES

  int age = 20;
  double marks = 85.5;
  String name = "Rahul";
  bool isActive = true;

  var college = "NITK";
  final department = "IT";
  const pi = 3.14159;

  print("VARIABLES");
  print(age);
  print(marks);
  print(name);
  print(isActive);
  print(college);
  print(department);
  print(pi);

  // PART 2: ARITHMETIC

  int a = 10;
  int b = 3;

  print("\nARITHMETIC");
  print(a + b);
  print(a - b);
  print(a * b);
  print(a / b);
  print(a ~/ b);
  print(a % b);

  // PART 3: OOP

  Student s1 = Student("Rahul", 20);
  s1.display();

  // ENCAPSULATION
  s1.name = "Aman";
  print(s1.name);

  // INHERITANCE
  Dog d = Dog("Tommy");
  d.eat();
  d.sound();

  // POLYMORPHISM
  Animal animal = Cat("Kitty");
  animal.sound();

  // ABSTRACTION
  Vehicle vehicle = Car();
  vehicle.start();
}

// BASE CLASS
class Student {
  String _name;
  int age;

  Student(this._name, this.age);

  String get name => _name;

  set name(String newName) {
    if (newName.isNotEmpty) {
      _name = newName;
    }
  }

  void display() {
    print("Student: $_name");
    print("Age: $age");
  }
}

// PARENT CLASS
class Animal {
  String name;

  Animal(this.name);

  void eat() {
    print("$name is eating");
  }

  void sound() {
    print("Animal makes a sound");
  }
}

// INHERITANCE AND POLYMORPHISM
class Dog extends Animal {
  Dog(String name) : super(name);

  @override
  void sound() {
    print("$name barks");
  }
}

class Cat extends Animal {
  Cat(String name) : super(name);

  @override
  void sound() {
    print("$name meows");
  }
}

// ABSTRACTION
abstract class Vehicle {
  void start();
}

class Car extends Vehicle {
  @override
  void start() {
    print("Car started");
  }
}
