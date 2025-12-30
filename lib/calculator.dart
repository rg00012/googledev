import 'dart:io';

/// Prompts the user to enter a number and returns it as a double.
/// It continuously prompts until a valid numeric input is provided.
double _getNumber(String prompt) {
  double? number;
  while (number == null) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    if (input == null || input.isEmpty) {
      print('Input cannot be empty. Please try again.');
      continue;
    }
    number = double.tryParse(input);
    if (number == null) {
      print('Invalid number. Please enter a valid numeric value.');
    }
  }
  return number;
}

/// Prompts the user to enter an operator and returns it.
/// It continuously prompts until a valid operator (+, -, *, /) is provided.
String _getOperator(String prompt) {
  String? operator;
  while (operator == null) {
    stdout.write(prompt);
    String? input = stdin.readLineSync();
    if (input == null || input.isEmpty) {
      print('Input cannot be empty. Please try again.');
      continue;
    }
    if (input == '+' || input == '-' || input == '*' || input == '/') {
      operator = input;
    } else {
      print('Invalid operator. Please use +, -, *, or /.');
    }
  }
  return operator;
}

/// Performs the calculation based on the given numbers and operator.
/// Throws an [ArgumentError] if division by zero is attempted.
double _calculate(double num1, String operator, double num2) {
  switch (operator) {
    case '+':
      return num1 + num2;
    case '-':
      return num1 - num2;
    case '*':
      return num1 * num2;
    case '/':
      if (num2 == 0) {
        throw ArgumentError('Division by zero is not allowed.');
      }
      return num1 / num2;
    default:
      // This case should ideally not be reached due to operator validation
      throw ArgumentError('An unexpected error occurred with the operator.');
  }
}

void main() {
  print('Welcome to the Dart Calculator!');

  bool continueCalculating = true;

  while (continueCalculating) {
    final double num1 = _getNumber('Enter the first number: ');
    final String operator = _getOperator('Enter an operator (+, -, *, /): ');
    final double num2 = _getNumber('Enter the second number: ');

    try {
      final double result = _calculate(num1, operator, num2);
      print('Result: $num1 $operator $num2 = $result');
    } on ArgumentError catch (e) {
      print('Error: ${e.message}');
    } catch (e) {
      print('An unexpected error occurred: ${e.toString()}');
    }

    // Ask user if they want to perform another calculation
    while (true) {
      stdout.write('Do you want to perform another calculation? (yes/no): ');
      String? choice = stdin.readLineSync()?.toLowerCase();
      if (choice == 'no' || choice == 'n') {
        continueCalculating = false;
        break;
      } else if (choice == 'yes' || choice == 'y') {
        break;
      } else {
        print('Invalid choice. Please enter "yes" or "no".');
      }
    }
    print(''); // Add a newline for better readability between calculations
  }

  print('Thank you for using the calculator!');
}