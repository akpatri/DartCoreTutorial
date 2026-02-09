//typedef
typedef Compare = int Function(Object a, Object b); 
void main(){
  //using typedef to define a function type
  Compare compareNumbers = (a, b) => (a as int).compareTo(b as int);
  
  //using the compare function
  int result = compareNumbers(10, 20);
  print('Comparison result: $result'); // prints: Comparison result: -1

  //using typedef for a callback function
  void sortList(List<int> list, Compare compare) {
    list.sort(compare);
  }

  List<int> numbers = [5, 2, 9, 1];
  sortList(numbers, compareNumbers);
  print('Sorted numbers: $numbers'); // prints: Sorted numbers: [1, 2, 5, 9]
}