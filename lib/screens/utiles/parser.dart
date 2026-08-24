List<String> tokenize(String expression) {
    final tokens = <String>[];
    var currentToken = '';

    const operations = ['+', '-', '×', '÷', '^'];
    const specialcaractere = ["√", "π", "!"];

    for (final char in expression.split('')) {
      if (char == '(' || char == ')') {
        if (currentToken.isNotEmpty) {
          tokens.add(currentToken);
          currentToken = '';
        }
        tokens.add(char);
      } else if (char.trim().isEmpty) {
        if (currentToken.isNotEmpty) {
          tokens.add(currentToken);
          currentToken = '';
        }
      } else if (operations.contains(char) || specialcaractere.contains(char)) {
        if (currentToken.isNotEmpty) {
          tokens.add(currentToken);
          currentToken = '';
        }
        tokens.add(char);
      } else {
        currentToken += char;
      }
    }

    if (currentToken.isNotEmpty) {
      tokens.add(currentToken);
    }

    return tokens;
  }