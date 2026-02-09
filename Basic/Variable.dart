//variable of all types
void main() {
  //There is no premitive type in Dart. Everything is an object, including numbers and functions.
  //string variable
  //dart does not set initial value for non-nullable variables, so you must initialize them before use.
  String name = "John";
  int age = 30;
  double height = 5.9;
  bool isStudent = true;
  List<String> fruits = ["Apple", "Banana", "Orange"];
  Map<String, int> scores = {"Math": 90, "Science": 85, "English": 95};
  String? nullableString = null; // This variable can be , if null the print statement will print null

  //var variable
  var city = "New York"; // The type of this variable is inferred by value

  //dynamic variable
  dynamic dynamicVariable = "I can be anything";

  //late variable: (lazily initialized) It is useful when you want to delay the initialization of a variable until it is actually needed.
  late String lateVariable; // can be initialized later, but must be initialized before use
  lateVariable = "Now I am initialized";
  late String anotherLateVariable = "I am initialized at declaration";  // initialized when called for the first time

  //final vs const
  final DateTime now = DateTime.now(); // This is a runtime constant, it can be set once but its value is determined at runtime
  //error: const DateTime epoch = DateTime(1970, 1, 1); // This is a compile-time constant, its value is determined at compile time and cannot be changed
  
  //wildcard variable
  var _ = 1; // The underscore is a convention for a variable that is intentionally unused. It can be used to ignore a value, such as in a loop or a function parameter when you don't care about the value.

  //type casting
  dynamic someValue = "This is a string";
  String stringValue = someValue as String; // Explicitly cast to String
  print(stringValue);

}