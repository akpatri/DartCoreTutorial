// Custom Exception
class AgeException implements Exception {
  String message;
  AgeException(this.message);

  @override
  String toString() => "AgeException: $message";
}

void main() {
  print("Program started");

  int age = 15;

  // assert example
  assert(age >= 0, "Age cannot be negative");

  try {
    checkAge(age);
  }
  // on keyword for specific exception
  on AgeException catch (e, stackTrace) {
    print("Caught AgeException in main()");
    print(e);
    print("StackTrace:");
    print(stackTrace);
  }
  // catch for any other exception
  catch (e) {
    print("Unknown exception: $e");
  }
  finally {
    print("Finally block executed");
  }

  print("Program ended");
}

void checkAge(int age) {
  try {
    if (age < 18) {
      // throw custom exception
      throw AgeException("Age must be 18 or above");
    }
    print("Eligible for voting");
  }
  on AgeException {
    print("Exception caught in checkAge()");
    // rethrow to pass it to main()
    rethrow;
  }
}
