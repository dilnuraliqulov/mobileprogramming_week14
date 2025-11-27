import 'package:flutter_test/flutter_test.dart';
import 'package:mobileprogramming14/Calculator.dart';

void main() {
  group('Calculator.add()', () {
    late Calculator calculator;

    setUp(() {
      calculator = Calculator();
    });

    test('should return sum of two positive numbers', () {
      final result = calculator.add(5, 7);
      expect(result, 12);
    });

    test('should return sum of two negative numbers', () {
      final result = calculator.add(-5, -3);
      expect(result, -8);
    });

    test('should return correct sum for positive + negative', () {
      final result = calculator.add(10, -4);
      expect(result, 6);
    });

    test('should return correct sum when first number is zero', () {
      final result = calculator.add(0, 9);
      expect(result, 9);
    });

    test('should return correct sum when second number is zero', () {
      final result = calculator.add(8, 0);
      expect(result, 8);
    });

    test('should return zero when both are zero', () {
      final result = calculator.add(0, 0);
      expect(result, 0);
    });
  });
}
