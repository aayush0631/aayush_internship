class Car {
  final String brand;
  final String model;
  final int year;
  final bool isElectric;

  // 1️⃣ Parameterized Constructor (default main constructor)
  Car(this.brand, this.model, this.year, this.isElectric);

  // 2️⃣ Named Constructor (Electric car)
  Car.electric(this.brand, this.model, this.year)
      : isElectric = true;

  // 3️⃣ Named Constructor (Default values)
  Car.defaultCar()
      : brand = "Unknown",
        model = "Standard",
        year = 2000,
        isElectric = false;

  // 4️⃣ Factory Constructor
  factory Car.fromYear(String brand, String model, int year) {
    if (year >= 2022) {
      return Car(brand, model, year, true);
    } else {
      return Car(brand, model, year, false);
    }
  }

  // 5️⃣ Const Constructor
  const Car.constCar(this.brand, this.model, this.year, this.isElectric);

  void getInfo() {
    print("Brand: $brand");
    print("Model: $model");
    print("Year: $year");
    print("Electric: $isElectric");
    print("---------------------");
  }
}

void main() {

  // Parameterized constructor
  Car car1 = Car("Toyota", "Corolla", 2018, false);

  // Named constructor (electric)
  Car car2 = Car.electric("Tesla", "Model 3", 2023);

  // Named constructor (default values)
  Car car3 = Car.defaultCar();

  // Factory constructor
  Car car4 = Car.fromYear("BYD", "Seal", 2024);

  // Const constructor
  const Car car5 = Car.constCar("Honda", "Civic", 2015, false);

  car1.getInfo();
  car2.getInfo();
  car3.getInfo();
  car4.getInfo();
  car5.getInfo();
}