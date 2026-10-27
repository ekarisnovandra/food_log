import '../models/food_product.dart';

bool sameDay(DateTime first, DateTime second) =>
    first.year == second.year &&
    first.month == second.month &&
    first.day == second.day;

List<FoodEntry> entriesForDay(List<FoodEntry> entries, DateTime day) =>
    entries.where((entry) => sameDay(entry.loggedAt, day)).toList();

double dayCalories(List<FoodEntry> entries) =>
    entries.fold(0.0, (sum, entry) => sum + entry.calories);

double dayProtein(List<FoodEntry> entries) =>
    entries.fold(0.0, (sum, entry) => sum + entry.protein);

bool hasMissingNutrition(List<FoodEntry> entries) => entries.any(
      (entry) =>
          entry.product.caloriesPer100g == null ||
          entry.product.proteinPer100g == null,
    );

String formatNumber(num value, {int fractionDigits = 0}) =>
    value.toStringAsFixed(fractionDigits);

const _days = [
  'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'
];
const _shortDays = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
const _months = [
  'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
  'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
];

String dateLabel(DateTime date, {bool weekday = true}) {
  final prefix = weekday ? '${_days[date.weekday - 1]}, ' : '';
  return '$prefix${date.day} ${_months[date.month - 1]} ${date.year}';
}

String shortWeekday(DateTime date) => _shortDays[date.weekday - 1];
