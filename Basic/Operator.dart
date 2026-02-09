//all kind of operators in dart
void main() {
  //arithmetic operators
  int a = 10;
  int b = 5;
  print(a + b); // addition
  print(a - b); // subtraction
  print(a * b); // multiplication
  print(a / b); // division
  print(a % b); // modulus

  //assignment operators
  int c = 10;
  c += 5; // equivalent to c = c + 5
  print(c);
  c -= 3; // equivalent to c = c - 3
  print(c);
  c *= 2; // equivalent to c = c * 2
  print(c);
  c ~/= 4; // equivalent to c = c ~/= 4 (integer division)
  print(c);

  //comparison operators
  print(a == b); // equal to
  print(a != b); // not equal to
  print(a > b); // greater than
  print(a < b); // less than
  print(a >= b); // greater than or equal to
  print(a <= b); // less than or equal to 

  //logical operators
  bool x = true;
  bool y = false;
  print(x && y); // logical AND
  print(x || y); // logical OR
  print(!x); // logical NOT

  //Type test operators
  print(a is int); // checks if a is of type int
  print(a is! String); // checks if a is not of type String

  //null-aware operators
  String? nullableString = null;
  print(nullableString ?? "Default value"); // if nullableString is not null, it will retrun its value, otherwise it will return "Default value"
  nullableString ??= "Now it has a value"; // if nullableString is null, it will assign "Now it has a value" to it
  print(nullableString);

  //bitwise operators
  int d = 5; // 0101 in binary
  int e = 3; // 0011 in binary
  print(d & e); // bitwise AND (0101 & 0011 = 0001)
  print(d | e); // bitwise OR (0101 | 0011 = 0111)
  print(d ^ e); // bitwise XOR (0101 ^ 0011 = 0110)
  print(~d); // bitwise NOT (~0101 = 1010)
  print(d << 1); // left shift (0101 << 1 = 101
  print(d >> 1); // right shift (0101 >> 1 = 0010)

  //ternary operator is a shorthand for an if-else statement. It is used to evaluate a condition and return one of two values based on the result of the condition.
  const int g = 20;
  const String result2 = g > 15 ? "Greater than 15" : "Less than or equal to 15"; // Since g is a constant, the result can also be a constant.
  print(result2);

  //cascade notation operator (..) 
  // allows you to perform a sequence of operations on the same object without having to repeat the object reference.
  var buffer = StringBuffer()
    ..write('Hello')
    ..write(' ')
    ..write('World');
  
  //null-aware cascade operator (?..)
  // allows you to perform a sequence of operations on an object that might be null. If the object is null, the entire expression evaluates to null instead of throwing a NoSuchMethodError.
  StringBuffer? nullableBuffer;
  nullableBuffer
    ?..write('This will not be written because nullableBuffer is null')
    ..write('This will also not be written');
  
  //spread operator (...) or (...? for null-aware)
  // allows you to insert all the elements of a collection into another collection.
  List<int> list1 = [1, 2, 3];
  List<int> list2 = [4, 5, 6];
  List<int> combinedList = [...list1, ...list2];
  print(combinedList); // Output: [1, 2, 3, 4, 5, 6]
  // null-aware spread operator
  List<int>? nullableList;
  List<int> combinedList2 = [...?nullableList, ...list1]; // If nullableList is null, it will be treated as an empty list and won't cause an error.
  print(combinedList2); // Output: [1, 2, 3]

}