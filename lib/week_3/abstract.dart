abstract class Shape {

  String color;
  Shape(this.color);

  // Abstract methods — MUST be implemented by subclasses
  double calculateArea();
  double calculatePerimeter();

  // Concrete method — shared implementation
  void describe() {
    print('$color ${runtimeType}: area=${calculateArea().toStringAsFixed(2)}');
  }
}

class Circle extends Shape {
  double radius;
  Circle(super.color, this.radius);

  @override
  double calculateArea() => 3.14159 * radius * radius;

  @override
  double calculatePerimeter() => 2 * 3.14159 * radius;
}

class Rectangle extends Shape {

  double width, height;
  Rectangle(super.color, this.width, this.height);

  @override
  double calculateArea() => width * height;

  @override
  double calculatePerimeter() => 2 * (width + height);
}

 

class Triangle extends Shape {

  double base, height, side1, side2;
  Triangle(super.color, this.base, this.height, this.side1, this.side2);

  @override
  double calculateArea() => 0.5 * base * height;

  @override
  double calculatePerimeter() => base + side1 + side2;
}

 

// Shape s = Shape('red');  // ERROR — cannot instantiate abstract class
void main(){
  var c = Circle('red', 5.0);

  c.describe();  // red Circle: area=78.54
}
