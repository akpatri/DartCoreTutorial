//asynchronous programming allows you to perform tasks that may take some time to complete without blocking the main thread of execution. In Dart, you can use the async and await keywords to work with asynchronous code.
//Async functions: An async function is a function that is marked with the async keyword. It allows you to use the await keyword inside the function to wait for asynchronous operations to complete before proceeding with the rest of the code. For example:
//future and Stream: A Future is a type that represents a value that may not be available yet but will be available in the future. It is used to handle asynchronous operations that return a single value. A Stream, on the other hand, is a sequence of asynchronous events that can emit multiple values over time. It is used to handle asynchronous operations that return a series of values. For example:
//Using Future to handle asynchronous operations that return a single value:
Future<String> fetchData() async {
  // Simulating a network request that takes 2 seconds to complete
  await Future.delayed(Duration(seconds: 2));
  return "Data fetched successfully!"; //wrapped in Future automatically
}

//Using Stream to handle asynchronous operations that return a series of values:
Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(Duration(seconds: 1)); // Simulating a delay of 1 second between each count
    yield i; // Emitting the current count value
  }
}


void main() async {
  print("Fetching data...");
  String result = await fetchData(); // Using await to wait for the fetchData function to complete
  print(result); // Output: Data fetched successfully!

  //using stream
  await for (int count in countStream(5)) { // Using await for to listen to the stream and print each emitted value
    print(count); // Output: 1, 2, 3, 4, 5 (with a delay of 1 second between each)
  }
  
}