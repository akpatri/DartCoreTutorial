// Importing core libraries
import 'dart:math';

// Importing libraries from external packages
//import 'package:test/test.dart';

// Importing files
//import 'path/to/my_other_file.dart';


//varibale
var name = 'Voyager I';
var year = 1977;
var antennaDiameter = 3.7;
var flybyObjects = ['Jupiter', 'Saturn', 'Uranus', 'Neptune'];
var image = {
  'tags': ['saturn'],
  'url': '//path/to/saturn.jpg',
};

//control flow
void controlFlow() {
  if (year >= 2001) {
    print('21st century');
  } else if (year >= 1901) {
    print('20th century');
  }

  for (final object in flybyObjects) {
    print(object);
  }

  for (int month = 1; month <= 12; month++) {
    print(month);
  }

  while (year < 2016) {
    year += 1;
  }
}

//function
String describeFlybyObjects(List<String> flybyObjects) {
  var description = 'The Voyager spacecraft flew by ';
  for (var i = 0; i < flybyObjects.length; i++) {
    if (i > 0) {
      description += ' and ';
    }
    description += flybyObjects[i];
  }
  return description;
}

//class
class Spacecraft {
  String name;
  DateTime launchDate;
  // Read-only non-final get property
  int? get launchYear => launchDate?.year;

  Spacecraft(this.name, this.launchDate); //constructor with assignment to members

  void describe() {
    print('Spacecraft: $name');
    print('Launch Year: $launchYear');
  }
}
//Inheritance
class Orbiter extends Spacecraft {
  String orbitingBody;

  Orbiter(String name, DateTime launchDate, this.orbitingBody)
      : super(name, launchDate); //calling the superclass constructor to initialize inherited members 
}
//Mixins
mixin Piloted {
  void pilot() {
    print('Piloting the spacecraft!');
  }
}
//Using mixin
class PilotedOrbiter extends Spacecraft with Piloted {
  String orbitingBody;

  PilotedOrbiter(String name, DateTime launchDate, this.orbitingBody)
      : super(name, launchDate);
}

//async
Future<void> mainAsync() async {
  print('Starting async operations...');
  await Future.delayed(Duration(seconds: 2));
  print('Async operations completed!');
}

//Exceptions
void exceptionHandling() {
  try {
    throw FormatException('This is a format exception');
  } on FormatException catch (e) {
    print('Caught a FormatException: $e');
  } catch (e) {
    print('Caught an exception: $e');
  } finally {
    print('This will always execute.');
  }
}

//enum
enum PlanetType { terrestrial, gas, ice }
//enanched enum
/// Enum that enumerates the different planets in our solar system
/// and some of their properties.
enum Planet {
  mercury(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  venus(planetType: PlanetType.terrestrial, moons: 0, hasRings: false),
  // ···
  uranus(planetType: PlanetType.ice, moons: 27, hasRings: true),
  neptune(planetType: PlanetType.ice, moons: 14, hasRings: true);

  /// A constant generating constructor
  const Planet({
    required this.planetType,
    required this.moons,
    required this.hasRings,
  });

  /// All instance variables are final
  final PlanetType planetType;
  final int moons;
  final bool hasRings;

  /// Enhanced enums support getters and other methods
  bool get isGiant =>
      planetType == PlanetType.gas || planetType == PlanetType.ice;
}


//entry code
void main() {
  print('Hello, World!');

  //class
  var voyager = Spacecraft('Voyager I', DateTime(1977, 9, 5));
  voyager.describe();

  //enum
  final yourPlanet = Planet.mercury;
  if (!yourPlanet.isGiant) {
    print('Your planet is not a "giant planet".');
  }

}
