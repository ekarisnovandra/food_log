import 'package:flutter_test/flutter_test.dart';
import 'package:foodlog/models/food_product.dart';

void main() {
  test('Membaca kalori dan protein per 100 g dari JSON', () {
    final product = FoodProduct.fromJson({
      'code': '123',
      'product_name': 'Contoh Oatmeal',
      'brands': 'Contoh',
      'nutriments': {
        'energy-kcal_100g': 380,
        'proteins_100g': '13.5',
      },
    });
    expect(product.name, 'Contoh Oatmeal');
    expect(product.caloriesPer100g, 380.0);
    expect(product.proteinPer100g, 13.5);
  });

  test('Field nutrisi yang tidak tersedia tetap null', () {
    final product = FoodProduct.fromJson({'product_name': 'Tanpa Data'});
    expect(product.caloriesPer100g, isNull);
    expect(product.proteinPer100g, isNull);
  });

  test('Catatan 100 g menghitung nutrisi sesuai data produk', () {
    final product = FoodProduct.fromJson({
      'product_name': 'Susu',
      'nutriments': {'energy-kcal_100g': 60, 'proteins_100g': 3.4},
    });
    final entry = FoodEntry(
      id: '1',
      product: product,
      grams: 100,
      loggedAt: DateTime(2026, 10, 26),
    );
    expect(entry.calories, 60);
    expect(entry.protein, 3.4);
    expect(FoodEntry.fromJson(entry.toJson()).product.name, 'Susu');
  });
}
