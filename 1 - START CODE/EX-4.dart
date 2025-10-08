void main() {
  // Map of pizza prices
  const pizzaPrices = {
    'margherita': 5.5,
    'pepperoni': 7.5,
    'vegetarian': 6.5,
  };
  // Example order
  const order = ['margherita', 'pepperoni', 'pineapple'];

  // Your code
  double total = 0;

  for (final pizza in order) {
    final price = pizzaPrices[pizza];
    if (price == null) {
      print('$pizza pizza is not on the menu');
      continue;
    }
    total += price;
  }

  if (total > 0) {
    final totalStr = (total == total.toInt())
        ? total.toInt().toString()
        : total.toStringAsFixed(2);
    print('Total: \$$totalStr');
  }
}
