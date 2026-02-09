void main(){
  //list, set, and map types in Dart
  List<int> numbers = const [1, 2, 3, 4, 5]; // immutable list
  Set<String> fruits = const {'apple', 'banana', 'orange'}; // immutable set
  Map<String, int> ages = const {'Alice': 30, 'Bob': 25, 'Charlie': 35}; // immutable map

  //different ways to define collections
  var numberList = [10, 20, 30]; // list literal
  var fruitSet = {'mango', 'grape', 'kiwi'}; // set literal
  var ageMap = {'David': 40, 'Eva': 28}; // map literal

  //accessing collection elements
  var firstNumber = numberList[0]; // access list element by index
  var hasMango = fruitSet.contains('mango'); // check if set contains an element
  var davidAge = ageMap['David']; // access map value by key  

  //iterating over collections
  for (var number in numberList) {
    print('Number: $number');
  }
  fruitSet.forEach((fruit) => print('Fruit: $fruit'));
  ageMap.forEach((name, age) => print('$name is $age years old  '));

//null safety with collections
  List<String?> nullableList = ['hello', null, 'world']; // list with nullable elements
  Set<int?> nullableSet = {1, null, 3}; // set with nullable elements
  Map<String, int?> nullableMap = {'key1': 100, 'key2': null}; // map with nullable values
//handling null values
  for (var item in nullableList) {
    if (item != null) {
      print('Item: $item');
    } else {
      print('Item is null');
    }
  }
  // Using null-aware operators
  int? length = nullableList[1]?.length; // length will be null if the
  print('Length: $length'); // prints: Length: null


  String? presentKey = 'Apple';
  String? absentKey = null;
  int? presentValue = 3;
  int? absentValue = null;
  var itemsA = {presentKey: absentValue}; // {Apple: null}
  var itemsB = {presentKey: ?absentValue}; // {}
  var itemsC = {absentKey: presentValue}; // {null: 3}
  var itemsD = {?absentKey: presentValue}; // {}
  var itemsE = {absentKey: absentValue}; // {null: null}
  var itemsF = {?absentKey: ?absentValue}; // {}

  //nested control flow collections
  //list with if and for
  var nestedList = [
    'start',
    if (numbers.length > 3) 'more than three numbers',
    for (var fruit in fruits) fruit.toUpperCase(),
    'end'
  ];

}