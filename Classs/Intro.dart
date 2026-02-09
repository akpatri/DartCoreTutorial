//class
class Intro {
    //class defines a implict interface that can be implemented by other classes. The properties and methods defined in the Intro class will be available to any class that implements it, allowing for code reuse and polymorphism.

    String name=""; //non-nullable property must be initialized with a default value or in the constructor
    int _age; //private property (indicated by the underscore) that can only be accessed within the Intro class
    String? city; //nullable property (indicated by the question mark) that can hold a null value
    static String country = "USA"; //static property that belongs to the class rather than an instance of the class
    
    //as private property exposed through interface,hence we need to provide a getter and setter for it
    int get age => _age; //getter for the private property _age
    set age(int value) => _age = value; //setter for the private property _age

    Intro(this.name, this._age, this.city); //constructor that initializes the properties
    Intro.withoutCity(this.name, this._age); //named constructor that initializes name and age, but not city
    //constant constructor that initializes all properties and creates a compile-time constant instance
    //const Intro(this.name); all the fields must be final for a constant constructor

    void displayInfo() {
        print("Name: $name");
        print("Age: $_age");
        print("City: $city");
    }

    static void displayCountry() {
        print("Country: $country");
    }
}

//implict interface
class Person implements Intro { //all the instance method and field inherited
    @override
    String name; 
    @override
    String? city;
    int _age; //private property that can only be accessed within the Person class

    Person(this.name,this.city,this._age);

    //impliment getter and setter for age as it is a private property in Intro class
    @override    
    int get age => _age; //getter for the private property _age
    @override
    set age(int value) => _age = value; //setter for the private property _age

    @override
    void displayInfo() {
        print("Name: $name");
        print("City: $city");
    }
}


void main() {
    Intro person1 = Intro("Alice", 30, "New York");
    person1.displayInfo();

    Intro person2 = Intro.withoutCity("Bob", 25);
    person2.displayInfo();

    //constant constructor 
    //var person3 = const Intro("Charlie", 40, "Los Angeles");

}