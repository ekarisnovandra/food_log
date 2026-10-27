/// Satu produk dari Open Food Facts atau makanan yang diinput manual.
class FoodProduct {
  final String code;
  final String name;
  final String brand;
  final double? caloriesPer100g;
  final double? proteinPer100g;
  final String? imageUrl;

  const FoodProduct({
    required this.code,
    required this.name,
    required this.brand,
    required this.caloriesPer100g,
    required this.proteinPer100g,
    required this.imageUrl,
  });

  bool get isManual => code.startsWith('manual-');

  factory FoodProduct.fromJson(Map<String, dynamic> json) {
    final rawNutriments = json['nutriments'];
    final nutriments = rawNutriments is Map
        ? Map<String, dynamic>.from(rawNutriments)
        : <String, dynamic>{};

    // Gunakan nama bahasa Indonesia bila disediakan oleh Open Food Facts.
    final name = [
      _text(json['product_name_id']),
      _text(json['product_name']),
      _text(json['product_name_en']),
    ].firstWhere((value) => value.isNotEmpty, orElse: () => 'Produk tanpa nama');
    final kcal = _number(nutriments['energy-kcal_100g']);
    final energyKj = _number(nutriments['energy_100g']);
    final image = [
      _text(json['image_front_small_url']),
      _text(json['image_small_url']),
    ].firstWhere((value) => value.isNotEmpty, orElse: () => '');

    return FoodProduct(
      code: _text(json['code']),
      name: name,
      brand: _text(json['brands']).isEmpty
          ? 'Merek tidak tersedia'
          : _text(json['brands']),
      caloriesPer100g: kcal ?? (energyKj == null ? null : energyKj / 4.184),
      proteinPer100g: _number(nutriments['proteins_100g']),
      imageUrl: image.startsWith('https://') ? image : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'code': code,
        'product_name': name,
        'product_name_id': name,
        'brands': brand,
        'image_front_small_url': imageUrl,
        'nutriments': {
          'energy-kcal_100g': caloriesPer100g,
          'proteins_100g': proteinPer100g,
        },
      };

  static String _text(Object? value) => value?.toString().trim() ?? '';

  static double? _number(Object? value) {
    final number = value is num
        ? value.toDouble()
        : double.tryParse(value?.toString() ?? '');
    if (number == null || !number.isFinite || number < 0) return null;
    return number;
  }
}

class FoodEntry {
  final String id;
  final FoodProduct product;
  final int grams;
  final DateTime loggedAt;

  const FoodEntry({
    required this.id,
    required this.product,
    required this.grams,
    required this.loggedAt,
  });

  double get calories => (product.caloriesPer100g ?? 0) * grams / 100;
  double get protein => (product.proteinPer100g ?? 0) * grams / 100;

  Map<String, dynamic> toJson() => {
        'id': id,
        'product': product.toJson(),
        'grams': grams,
        'loggedAt': loggedAt.toIso8601String(),
      };

  factory FoodEntry.fromJson(Map<String, dynamic> json) => FoodEntry(
        id: json['id'].toString(),
        product: FoodProduct.fromJson(
          Map<String, dynamic>.from(json['product'] as Map),
        ),
        grams: (json['grams'] as num).toInt(),
        loggedAt: DateTime.parse(json['loggedAt'] as String),
      );
}
