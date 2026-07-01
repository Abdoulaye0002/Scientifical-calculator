import 'package:flutter_test/flutter_test.dart';
import 'package:kingdom/screens/utiles/parser.dart';

void main() {
  test('tokenize should not emit empty tokens for parentheses', () {
    final parser = Parser();
    final tokens = parser.tokenize('3+4×(1-5)^2^3');

    expect(tokens, containsAllInOrder(['3', '+', '4', '×', '(', '1', '-', '5', ')', '^', '2', '^', '3']));
    expect(tokens, isNot(contains('')));
  });
}
