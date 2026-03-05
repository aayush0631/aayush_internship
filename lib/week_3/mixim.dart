// Base class
class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void info() {
    print('Name: $name, Age: $age');
  }
}

// Define mixins
mixin Walkable {
  double walkSpeed = 3.5; // km/h

  void walk() => print('Walking at ${walkSpeed} km/h');
  void stop() => print('Stopped walking');
}

mixin Swimmable {
  double swimSpeed = 2.0;

  void swim() => print('Swimming at ${swimSpeed} km/h');
  void dive() => print('Diving underwater');
}

mixin Flyable {
  double flySpeed = 50.0;

  void fly() => print('Flying at ${flySpeed} km/h');
  void land() => print('Landing');
}

// Apply mixins
class Dog extends Animal with Walkable {
  Dog(super.name, super.age);
}

class Duck extends Animal with Walkable, Swimmable, Flyable {
  Duck(super.name, super.age);
}

class Fish extends Animal with Swimmable {
  Fish(super.name, super.age);
}

void main() {
  var duck = Duck('Donald', 3);
  duck.info();
  duck.walk();
  duck.swim();
  duck.fly();
}