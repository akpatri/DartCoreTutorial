//method: instance method, operator method, static method, abstract method, async method, generator method, getter and setter, abstract method, extension method, mixin method, and more.
//Instance Methods: An instance method is a method that is associated with an instance of a class. It can access and modify the properties of the instance. For example:
class Person {
    String name;
    int age;

    Person(this.name, this.age); //Constructor that initializes the properties name and age

    void displayInfo() { //Instance method that displays the information of the person
        print("Name: $name");
        print("Age: $age");
    }
}
//Operator Methods: An operator method is a method that defines the behavior of an operator when applied to instances of a class. It is defined using the operator keyword followed by the operator symbol. For example:
class Point {
    double x;
    double y;

    Point(this.x, this.y); //Constructor that initializes the properties x and y

    Point operator +(Point other) { //Operator method that defines the behavior of the + operator for Point instances
        return Point(x + other.x, y + other.y);
    }
}
//Static Methods: A static method is a method that belongs to the class rather than an instance of the class. It can be called without creating an instance of the class. For example:
class MathUtils {
    static double pi = 3.14159; //Static property that belongs to the class

    static double calculateArea(double radius) { //Static method that calculates the area of a circle given its radius
        return pi * radius * radius;
    }
}
//Abstract Methods: An abstract method is a method that is declared but not implemented in an abstract class. It must be implemented by any non-abstract subclass. For example:
abstract class Shape {
    double area(); //Abstract method that must be implemented by subclasses to calculate the area of the shape
    void concreteMethod() { //Concrete method that can be called by subclasses
        print("This is a concrete method in the Shape class.");
    }
}
class Circle extends Shape {
    double radius;

    Circle(this.radius); //Constructor that initializes the property radius

    @override
    double area() { //Implementation of the abstract method area to calculate the area of the circle
        return MathUtils.pi * radius * radius;
    }
}
//getter and setter: A getter is a method that retrieves the value of a property, while a setter is a method that sets the value of a property. They are defined using the get and set keywords, respectively. For example:
class Rectangle {
    double width;
    double height;

    Rectangle(this.width, this.height); //Constructor that initializes the properties width and height

    double get area => width * height; //Getter that calculates and returns the area of the rectangle

    set area(double value) { //Setter that sets the area of the rectangle by adjusting the width while keeping the height constant
        width = value / height;
    }
}

//noSuchMethod: The noSuchMethod is a special method that is called when an attempt is made to access a non-existent method or property on an object. It can be overridden to provide custom behavior when such an access occurs. For example:
class Logger {
    String name;

    Logger(this.name); //Constructor that initializes the property name

    @override
    void noSuchMethod(Invocation invocation) { //Override of the noSuchMethod to handle calls to non-existent methods or properties
        print("No such method: ${invocation.memberName}");
    }
}

//Extension Methods: An extension method is a way to add new functionality to existing classes without modifying the original class. It is defined using the extension keyword followed by the name of the extension and the type it extends. For example:
extension StringExtensions on String {
    String reverse() { //Extension method that reverses the characters in a string
        print("original string: $this");
        var reversed = split('').reversed.join('');
        print("reversed string: $reversed");
        return reversed;
    }
}

void main(){
    Person person = Person("Alice", 30);
    person.displayInfo();

    Point point1 = Point(2.0, 3.0);
    Point point2 = Point(4.0, 5.0);
    Point result = point1 + point2;
    print("Result of adding points: (${result.x}, ${result.y})");

    double area = MathUtils.calculateArea(5.0);
    print("Area of circle with radius 5.0: $area");

    Circle circle = Circle(5.0);
    print("Area of the circle: ${circle.area()}");

    Rectangle rect = Rectangle(4.0, 5.0);
    print("Area of the rectangle: ${rect.area}");
    rect.area = 40.0; //Setting the area using the setter
    print("New width of the rectangle after setting area to 40.0: ${rect.width}");

    Logger logger = Logger("MyLogger");
    //logger.someNonExistentMethod(); //This will trigger the noSuchMethod

    String original = "Hello, World!";
    String reversed = original.reverse(); //Using the extension method to reverse the string
    StringExtensions(original).reverse(); //Using the extension method with the extension name
}
