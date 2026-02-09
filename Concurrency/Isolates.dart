//will discuss later
//isolate(background worker) is a way to run code in a separate thread of execution, allowing for concurrent programming in Dart. Each isolate has its own memory and event loop, and they communicate with each other using message passing.
//To create an isolate, you can use the Isolate.spawn() method, which takes a function and its arguments as parameters. The function will be executed in the new isolate, and you can use the SendPort and ReceivePort classes to send and receive messages between isolates. For example:
import 'dart:isolate';
void isolateFunction(SendPort sendPort) {
  // This function will be executed in the new isolate
  int result = 0;
  for (int i = 0; i < 1000000; i++) {
    result += i; // Perform some computation
  }
  sendPort.send(result); // Send the result back to the main isolate
}
void main() async {
  ReceivePort receivePort = ReceivePort(); // Create a ReceivePort to receive messages from the isolate
  Isolate.spawn(isolateFunction, receivePort.sendPort); // Spawn a new isolate and pass the SendPort of the ReceivePort
  

  int result = await receivePort.first; // Wait for the first message from the isolate
  print("Result from isolate: $result"); // Print the result received from the isolate
}