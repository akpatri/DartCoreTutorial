void main(){
  //all number types in dart are subtypes of num
  int a = 10;
  double b = 3.14;
  var hex = 0xFF; // hexadecimal
  var exponent = 1.5e3; // exponential notation

  //String type
  //different ways to define strings
  String singleQuotes = 'Single quotes';
  String doubleQuotes = "Double quotes";
  String rawString = r'Raw string: \n no escape sequences';
    String multiLine = '''This is a
multi-line string.'''; //multi-line string
  String greeting = 'Hello, $singleQuotes!'; // string interpolation

  //symbol type
  Symbol sym = #mySymbol; // defining a symbol used for reflection

  //type conversion
  double c = a.toDouble();
  //string to number conversion
  int d = int.parse("42");
  //number to string conversion
  String e = b.toStringAsFixed(2); // "3.14"  
  String f = a.toString(); // "10"


}