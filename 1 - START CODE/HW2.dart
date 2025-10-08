
bool isBalanced(String s) {
  final stack = <String>[];
  const pairs = {')': '(', ']': '[', '}': '{'};

  for (var i = 0; i < s.length; i++) {
    final ch = s[i];
    if (ch == '(' || ch == '[' || ch == '{') {
      stack.add(ch);
    } else if (ch == ')' || ch == ']' || ch == '}') {
      if (stack.isEmpty) return false;
      final top = stack.removeLast();
      if (top != pairs[ch]) return false;
    }
  }

  return stack.isEmpty;
}

void main(List<String> args) {
  // Example inputs from the homework
  final examples = ['{what is (42)}?', '[text}', '{[[(a)b]c]d}'];

  for (final ex in examples) {
    print(isBalanced(ex) ? 'Balanced' : 'Not balanced');
  }
}
