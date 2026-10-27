import 'package:flutter_test/flutter_test.dart';
import 'package:foodlog/models/food_product.dart';
import 'package:foodlog/utils/food_helpers.dart';

void main() {
  final product = FoodProduct.fromJson({
    'code': '1',
    'product_name': 'Nasi',
    'nutriments': {'energy-kcal_100g': 130, 'proteins_100g': 2.7}
  });

  test('Riwayat lintas hari dan hitungan per porsi', () {
    final entries = [
      FoodEntry(id: 'a', product: product, grams: 200,
          loggedAt: DateTime(2026, 10, 25)),
      FoodEntry(id: 'b', product: product, grams: 100,
          loggedAt: DateTime(2026, 10, 26)),
    ];
    final today = entriesForDay(entries, DateTime(2026, 10, 26));
    expect(today.length, 1);
    expect(dayCalories(today), 130);
    expect(dayProtein(today), 2.7);
    expect(entriesForDay(entries, DateTime(2026, 10, 25)).length, 1);
  });
}
