//functions : Named parameters, optional parameters, default parameters, and arrow functions
//if no return type is specified, it defaults to null

//getter and setter functions
String _name = "Dart";
String get name{
  print("Accessing name through getter");
  return _name;
} // getter function to access the private variable _name
set name(String newName)=> _name = newName; //setter function to modify the private variable _name


//named parameters
//if default value is not provided for a named parameter, it is considered optional and can be null unless marked as required.
void greetNamed({bool named=true, String? name, required int? age}) {
  print('Hello, $name! You are $age years old.');
}

//optional parameters
//optional parameters are defined using square brackets [] and can be null unless marked as required. They can also have default values.
void greetOptional(String name, [int? age]) {
  if (age != null) {
    print('Hello, $name! You are $age years old.');
  } else {
    print('Hello, $name!');
  }
}
//mixing positional, named and optional parameters
void greetMixed(String name, {int? age, String? city}, [String? country]) {
  print('Hello, $name!');
  if (age != null) {
    print('You are $age years old.');
  }
  if (city != null) {
    print('You live in $city.');
  }
  if (country != null) {
    print('Your country is $country.');
  }
}

//anynomous function
var greetAnonymous = (String name) {
  print('Hello, $name!');
};

//shortened function
int add(int a, int b) => a + b;

//Generators
//sync* generator(return Iterable) that yields values from 1 to n
Iterable<int> countTo(int n) sync* {
  for (int i = 1; i <= n; i++) {
    yield i; // yields the next value in the sequence
  }
}
//async* generator (return Stream) that yields values from 1 to n with a delay
Stream<int> asyncCountTo(int n) async* {
  for (int i = 1; i <= n; i++) {
    await Future.delayed(Duration(seconds: 1)); // simulates a delay
    yield i; // yields the next value in the sequence
  }
}

//external functions
//external functions are declared with the external keyword and are implemented outside of Dart, such as in native code or another language. They are often used for interoperability with platform-specific APIs or libraries.
external String getPlatformVersion(); // declares an external function to get the platform version

void main() {
  greetNamed(age:30, name: "Alice");
  greetOptional("Bob");
  print("Sum of 5 and 3 is ${add(5, 3)}");
}

