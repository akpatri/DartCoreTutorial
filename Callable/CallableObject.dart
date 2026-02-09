//something that implements call method is called callable class
class Adder {
  final int value;

  Adder(this.value);

  int call(int x) => value + x; //call method take any number of parameters and return any type, here it takes an int and returns an int
}
void main() {
  Adder add5 = Adder(5); //Creating an instance of the Adder class with a value of 5
  int result = add5(10); //Using the call method by treating the instance as a function, which adds 10 to the value of 5
  print(result); //Output: 15
}