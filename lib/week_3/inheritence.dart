class Animal {

  String name;
  int age;

  Animal(this.name, this.age);

  void eat() => print('$name is eating.');
  void sleep() => print('$name is sleeping.');

  // Will be overridden by subclasses

  String speak() => '...';
}

class Dog extends Animal {

  String breed;

  // Calling parent constructor with super

  Dog(super.name, super.age, this.breed);

  @override

  String speak() => 'Woof!';

  void fetch() => print('$name fetches the ball!');
}

class Cat extends Animal {

  bool isIndoor;

  Cat(super.name, super.age, this.isIndoor);

  @override

  String speak() => 'Meow!';
}

class Bird extends Animal {

  double wingspan;

  Bird(super.name, super.age, this.wingspan);

  @override

  String speak() => 'Tweet!';

  void fly() => print('$name soars with ${wingspan}cm wingspan.');
}
class Human extends Animal{

  double height;

  Human(super.name,super.age,this.height);

  @override
  String speak() => 'talk';
}

void main(){
  Animal human1=Animal('aayush', 24);
  human1.speak();
  Human man=Human('aayush', 24, 175);
  print(man.speak);
}