import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/food_product.dart';
import '../theme/app_theme.dart';

/// Dialog/lembar input harus memiliki controller sendiri.
/// Controller dibuang ketika widget dialog benar-benar keluar dari tree,
/// bukan segera setelah Future Navigator.pop() selesai.
class FoodPortionSheet extends StatefulWidget {
  final FoodProduct product;

  const FoodPortionSheet({super.key, required this.product});

  @override
  State<FoodPortionSheet> createState() => _FoodPortionSheetState();
}

class _FoodPortionSheetState extends State<FoodPortionSheet> {
  final _gramsController = TextEditingController(text: '100');

  @override
  void dispose() {
    _gramsController.dispose();
    super.dispose();
  }

  void _save() {
    final value = int.tryParse(_gramsController.text);
    if (value == null || value < 1 || value > 10000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan porsi antara 1–10.000 gram.')),
      );
      return;
    }
    FocusScope.of(context).unfocus();
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(
          22,
          4,
          22,
          MediaQuery.viewInsetsOf(context).bottom + 25,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Catat ${widget.product.name}',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 7),
            const Text('Berapa gram yang kamu konsumsi?',
                style: TextStyle(color: AppColors.secondary)),
            const SizedBox(height: 17),
            TextField(
              controller: _gramsController,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onSubmitted: (_) => _save(),
              decoration: const InputDecoration(
                labelText: 'Porsi (gram)',
                suffixText: 'g',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.check_rounded),
                label: const Text('Simpan catatan'),
              ),
            ),
          ],
        ),
      );
}

class ManualFoodResult {
  final FoodProduct product;
  final int grams;

  const ManualFoodResult({required this.product, required this.grams});
}

class ManualFoodDialog extends StatefulWidget {
  const ManualFoodDialog({super.key});

  @override
  State<ManualFoodDialog> createState() => _ManualFoodDialogState();
}

class _ManualFoodDialogState extends State<ManualFoodDialog> {
  final _name = TextEditingController();
  final _calories = TextEditingController();
  final _protein = TextEditingController();
  final _grams = TextEditingController(text: '100');

  @override
  void dispose() {
    _name.dispose();
    _calories.dispose();
    _protein.dispose();
    _grams.dispose();
    super.dispose();
  }

  double? _optionalNumber(String value) {
    if (value.trim().isEmpty) return null;
    final number = double.tryParse(value.trim().replaceAll(',', '.'));
    if (number == null || !number.isFinite || number < 0) return -1;
    return number;
  }

  void _save() {
    final title = _name.text.trim();
    final portion = int.tryParse(_grams.text);
    final kcal = _optionalNumber(_calories.text);
    final pro = _optionalNumber(_protein.text);
    if (title.isEmpty ||
        portion == null ||
        portion < 1 ||
        portion > 10000 ||
        kcal == -1 ||
        pro == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi nama, porsi 1–10.000 g, dan angka nutrisi yang valid.'),
        ),
      );
      return;
    }
    final product = FoodProduct(
      code: 'manual-${DateTime.now().microsecondsSinceEpoch}',
      name: title,
      brand: 'Input pribadi',
      caloriesPer100g: kcal,
      proteinPer100g: pro,
      imageUrl: null,
    );
    FocusScope.of(context).unfocus();
    Navigator.of(context).pop(
      ManualFoodResult(product: product, grams: portion),
    );
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: const Text('Makanan manual'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Untuk masakan rumahan yang tidak ada di API. '
                'Masukkan nilai nutrisi berdasarkan informasi yang kamu miliki.',
                style: TextStyle(color: AppColors.secondary, fontSize: 12),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Nama makanan *'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _calories,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                    labelText: 'Kalori per 100 g', suffixText: 'kkal'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _protein,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                    labelText: 'Protein per 100 g', suffixText: 'g'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _grams,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                    labelText: 'Porsi yang dimakan *', suffixText: 'g'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Batal'),
          ),
          FilledButton(onPressed: _save, child: const Text('Simpan')),
        ],
      );
}
