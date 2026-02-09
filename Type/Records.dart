void main() {
  // Records with explicit types
  (int, String, bool) recordA = (1, "Dart", true);
  (String name, int age) recordB = (name: "John", age: 25);
  (int, bool isActive, double) recordC = (10, isActive: false, 99.9);

  // Records with type inference
  var record1 = (42, "Hello", true);
  var record2 = (name: "Alice", age: 30);
  var record3 = (100, isActive: false, score: 95.5);

  // Accessing record fields
  print(recordA.$1);            // 1
  print(recordA.$2);            // Dart
  print(recordA.$3);            // true

  print(recordB.name);          // John
  print(recordB.age);           // 25

  print(recordC.$1);            // 10
  print(recordC.isActive);      // false
  print(recordC.$2);            // 99.9

  print(record1.$1);            // 42
  print(record2.name);          // Alice
  print(record3.isActive);      // false
}
