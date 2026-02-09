//Branch if, if-case, switch-case
void main() {
  //if statement
  int number = 10;
  if (number > 0) {
    print('The number is positive.');
  } else if (number < 0) {
    print('The number is negative.');
  } else {
    print('The number is zero.');
  }

  //if-case statement
  if( 5 case 5) {
    print('Matched the case for 5');
  } else {
    print('Did not match the case for 5');
  }

  //switch-case statement 
  var command = 'OPEN';
  switch (command) {
  case 'OPEN':
    continue newCase; // Continues executing at the newCase label.

  case 'DENIED': // Empty case falls through. if you don't want to fall through, you can use break; 
  case 'CLOSED':
    return; // Runs for both DENIED and CLOSED,

  newCase:
  case 'PENDING':
    break; // Runs for both OPEN and PENDING.
   case _:
    print('This case matches anything not matched by previous cases');
  default:
    print('same as case _: This case matches anything not matched by previous cases');
 
}
  
  //switch-case with pattern matching
  var value = 42;
  switch (value) {
    case int n when n > 0:
      print('Positive integer: $n');
      break; //break is optional for non-empty cases
    case int n when n < 0:
      print('Negative integer: $n');
      break;
    case 0:
      print('Zero');
      break;
    default:
      print('Not an integer');
  }

  //switch expression
  var status = 'OPEN';
  var message = switch (status) {
    'OPEN' || 'ON' => 'The door is open.',
    'CLOSED' || "OFF" => 'The door is closed.',
    'PENDING' => 'The door is pending.',
    !="OPEN" && !="ON" && !="CLOSED" && !="OFF" && !="PENDING" || =="Checking"=> 'The door status is Checking.',
    _ => 'Unknown status.'
  };

  //when in if, swich, and switch expression
  //used for adding extra conditions to cases in switch statements and expressions, and to if statements
  var age = 25;
  if (age case int n when n >= 18) {
    print('You are an adult.');
  } else {
    print('You are a minor.');
  }
  // In a switch statement
  var grade = 'A';
  switch (grade) {
    case 'A' when age >= 18:
      print('Excellent work, adult!');
      break;
    case 'A':
      print('Excellent work, minor!');
      break;
    default:
      print('Keep trying!');
  }
  // In a switch expression
  var feedback = switch (grade) {
    'A' when age >= 18 => 'Excellent work, adult!',
    'A' => 'Excellent work, minor!',
    _ => 'Keep trying!'
  };
  print(feedback);

  
}