//DotShorthand is a shorthand for creating a new instance of a class and calling a method on that instance in a single expression. It is denoted by the .. operator. 
/*
following and then optionally chain other operations onto it:
    Identifier: .myValue
    Constructor: .new()
    Constant creation: const .myValue()
*/
// Use dot shorthand syntax on enums:
enum Status { none, running, stopped, paused }
Status currentStatus = .running; // Instead of Status.running

// Use dot shorthand syntax on a static method:
int port = .parse('8080'); // Instead of int.parse('8080')

// Uses dot shorthand syntax on a constructor:
class Point {
  final int x, y;
  Point(this.x, this.y);
  Point.origin() : x = 0, y = 0;
}
Point origin = .origin(); // Instead of Point.origin()



//For example:
class Person {
    String name;
    int age;

    Person(this.name, this.age); //Constructor that initializes the properties name and age

    void displayInfo() { //Instance method that displays the information of the person
        print("Name: $name");
        print("Age: $age");
    }
}
void main() {
    Person person = .new("Alice", 30)..displayInfo(); //Using dot shorthand to create a new instance of Person and call the displayInfo method on it, return object
    
}