//declaring an enum
enum Color { red, green, blue }
//declaring enhanced enum
enum Vehicle implements Comparable<Vehicle> {
  car(tires: 4, passengers: 5, carbonPerKilometer: 400),
  bus(tires: 6, passengers: 50, carbonPerKilometer: 800),
  bicycle(tires: 2, passengers: 1, carbonPerKilometer: 0);
  
  const Vehicle({ //constant generative constructor
    required this.tires,
    required this.passengers,
    required this.carbonPerKilometer,
  });

  final int tires; //instance variable must be final in an enum
  final int passengers;
  final int carbonPerKilometer;

  int get carbonFootprint => (carbonPerKilometer / passengers).round();
  bool get isTwoWheeled => this == Vehicle.bicycle;
  @override
  int compareTo(Vehicle other) => carbonFootprint - other.carbonFootprint;
}


//using enum
void main() {
  Color favoriteColor = Color.green;
  print("My favorite color is $favoriteColor");

  Vehicle myVehicle = Vehicle.car;
  print("My vehicle has ${myVehicle.tires} tires and a carbon footprint of ${myVehicle.carbonFootprint} grams per passenger-kilometer.");
}