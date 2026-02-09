
//generic syntax
//class ClassName<T1, T2, ...> { ... }
//ReturnType functionName<T1, T2, ...>(...) { ... }

//generic class example
class Box<T> {
  T content;
  Box(this.content);
}
//generic function example
T getFirst<T>(List<T> items) {
  return items[0];
}

void main(){
 //generic class usage
  Box<int> intBox = Box<int>(123);
  Box<String> strBox = Box<String>("Hello");

  print('Integer Box contains: ${intBox.content}');
  print('String Box contains: ${strBox.content}');

  //generic function usage
  List<double> doubleList = [1.1, 2.2, 3.3];
  double firstDouble = getFirst<double>(doubleList);
  print('First element in doubleList: $firstDouble');

  List<String> stringList = ['apple', 'banana', 'cherry'];
  String firstString = getFirst<String>(stringList);
  print('First element in stringList: $firstString');
   
  
}