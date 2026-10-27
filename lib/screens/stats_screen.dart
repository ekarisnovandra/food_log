import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/food_product.dart';
import '../theme/app_theme.dart';
import '../utils/food_helpers.dart';
import '../widgets/common_widgets.dart';

class StatsScreen extends StatelessWidget {
  final List<FoodEntry> entries;
  const StatsScreen({super.key, required this.entries});

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final days = List.generate(7, (i) => DateTime(today.year, today.month,
        today.day - (6 - i)));
    final totals = days.map((day) => dayCalories(entriesForDay(entries, day))).toList();
    final weekTotal = totals.fold<double>(0, (sum, total) => sum + total);
    final maxCalories = math.max(1.0, totals.reduce(math.max));
    final activeDays = totals.where((total) => total > 0).length;
    final weekEntries = entries.where((e) =>
        !e.loggedAt.isBefore(days.first) &&
        e.loggedAt.isBefore(DateTime(today.year, today.month, today.day + 1)))
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 25, 20, 115),
      children: [
        const PageHeader(
          eyebrow: 'Ringkasan pekanan',
          title: 'Statistik',
          subtitle: 'Pantau pola konsumsi makanan dalam tujuh hari terakhir.',
        ),
        const SizedBox(height: 25),
        Row(children: [
          Expanded(child: _statTile(Icons.local_fire_department_rounded,
              formatNumber(weekTotal), 'Total kkal / 7 hari')),
          const SizedBox(width: 10),
          Expanded(child: _statTile(Icons.calendar_month_rounded,
              '$activeDays dari 7', 'Hari dengan catatan')),
        ]),
        const SizedBox(height: 20),
        AppCard(
          padding: const EdgeInsets.fromLTRB(17, 22, 17, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const SectionHeading(
              title: 'Kalori harian',
              note: 'Total berdasarkan makanan yang tercatat',
            ),
            const SizedBox(height: 23),
            SizedBox(
              height: 175,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < days.length; i++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              formatNumber(totals[i]),
                              style: const TextStyle(
                                  fontSize: 10, color: AppColors.secondary),
                            ),
                            const SizedBox(height: 7),
                            Container(
                              height: totals[i] == 0
                                  ? 5
                                  : math.max(10.0, (totals[i] / maxCalories) * 112),
                              decoration: BoxDecoration(
                                color: sameDay(days[i], today)
                                    ? AppColors.green
                                    : const Color(0xFFB6DDC4),
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(8)),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(shortWeekday(days[i]),
                                style: const TextStyle(
                                    fontSize: 11, color: AppColors.secondary)),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ]),
        ),
        const SizedBox(height: 19),
        AppCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Rata-rata 7 hari',
                style: TextStyle(color: AppColors.secondary, fontSize: 12)),
            const SizedBox(height: 7),
            Text('${formatNumber(weekTotal / 7)} kkal / hari',
                style: const TextStyle(
                    fontWeight: FontWeight.w900, fontSize: 23, color: AppColors.ink)),
            const SizedBox(height: 12),
            Text('${weekEntries.length} total catatan makanan dalam 7 hari.',
                style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
          ]),
        ),
        const SizedBox(height: 16),
        const Text('Angka berasal dari catatan pribadi, bukan rekomendasi '
            'kebutuhan kalori harian. Nilai yang tidak tersedia tidak dihitung.',
            style: TextStyle(color: AppColors.secondary, fontSize: 12,
                height: 1.45)),
      ],
    );
  }

  Widget _statTile(IconData icon, String value, String label) => AppCard(
        padding: const EdgeInsets.all(17),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, color: AppColors.green, size: 24),
          const SizedBox(height: 13),
          Text(value,
              style: const TextStyle(
                  fontSize: 21, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: 5),
          Text(label,
              style: const TextStyle(fontSize: 11.5, color: AppColors.secondary)),
        ]),
      );
}
