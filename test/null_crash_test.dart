import 'package:flutter_test/flutter_test.dart';
import 'package:mobileprogramming14/null_crash.dart';

void main() {
  test('User prints info without crashing', () {
    // ARRANGE
    final user = User(name: 'Dilnur', age: 20);

    // ACT & ASSERT → Should not throw
    expect(() => user.printInfo(), returnsNormally);
  });
}
