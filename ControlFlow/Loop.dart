//for, whild, do while, break, continue
void main() {
  //for loop
  for (int i = 0; i < 5; i++) {
    print("For Loop: $i");
  }

  //while loop
  int j = 0;
  while (j < 5) {
    print("While Loop: $j");
    j++;
  }

  //do-while loop
  int k = 0;
  do {
    print("Do-While Loop: $k");
    k++;
  } while (k < 5);

  //break statement
  for (int m = 0; m < 10; m++) {
    if (m == 5) {
      break; // exits the loop when m is equal to 5
    }
    print("Break Statement: $m");
  }

  //continue statement
  for (int n = 0; n < 10; n++) {
    if (n % 2 == 0) {
      continue; // skips the rest of the loop body for even numbers
    }
    print("Continue Statement: $n");
  }

  //labels with continue and break
  outerLoop: for (int x = 0; x < 3; x++) {
    innerLoop: for (int y = 0; y < 3; y++) {
      if (x == 1 && y == 1) {
        continue outerLoop; // skips to the next iteration of the outer loop
      }
      if (x == 2 && y == 2) {
        break outerLoop; // exits the outer loop when x is 2 and y is 2
      }
      print("Label Example: x=$x, y=$y");
    }
  }
  
}

