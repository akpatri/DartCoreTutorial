//will see it later
//A mixin is a way to reuse code across multiple classes without using inheritance.
//To create a mixin, you use the `mixin` keyword followed by the name of the mixin. You can then define methods and properties in the mixin as you would in a regular class. To use a mixin in a class, you use the `with` keyword followed by the name of the mixin.
mixin A {
  void methodA() {
    print("Method A");
  }
}
mixin B {
  void methodA() {
    print("Method A in mixin B");
  }
  void methodB() {
    print("Method B");
  }
}

class C with A, B {
  void methodC() {
    print("Method C");
  }
}