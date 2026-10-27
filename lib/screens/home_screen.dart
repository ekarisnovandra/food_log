import 'package:flutter/material.dart';

import '../models/food_product.dart';
import '../theme/app_theme.dart';
import '../utils/food_helpers.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  final List<FoodEntry> entries;
  final VoidCallback openSearch;
  final VoidCallback openLog;
  const HomeScreen({
    super.key,
    required this.entries,
    required this.openSearch,
    required this.openLog,
  });

  @override
  Widget build(BuildContext context) {
    final today = entriesForDay(entries, DateTime.now());
    final recent = today.take(3).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 115),
      children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.green,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.spa_rounded, color: Colors.white, size: 24),
          ),
          const SizedBox(width: 11),
          const Text('FoodLog',
              style: TextStyle(
                  fontSize: 23,
                  letterSpacing: -.5,
                  fontWeight: FontWeight.w900,
                  color: AppColors.ink)),
          const Spacer(),
          const CircleAvatar(
            radius: 19,
            backgroundColor: AppColors.softGreen,
            child: Icon(Icons.restaurant_menu_rounded,
                color: AppColors.green, size: 20),
          ),
        ]),
        const SizedBox(height: 28),
        Text(dateLabel(DateTime.now()),
            style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
        const SizedBox(height: 6),
        Text('Yuk, catat makanmu!',
            style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 7),
        const Text('Setiap pilihan kecil berarti untuk kebiasaan sehat.',
            style: TextStyle(color: AppColors.secondary, height: 1.5)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(23),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF23895A), Color(0xFF125B40)],
            ),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Icon(Icons.calendar_today_outlined,
                  color: Color(0xFFDBF5E4), size: 18),
              const SizedBox(width: 8),
              const Text('RINGKASAN HARI INI',
                  style: TextStyle(
                      color: Color(0xFFDBF5E4),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.1)),
              const Spacer(),
              Text('${today.length} catatan',
                  style: const TextStyle(color: Colors.white, fontSize: 12)),
            ]),
            const SizedBox(height: 23),
            Row(children: [
              Expanded(
                child: _heroStat(
                    formatNumber(dayCalories(today)), 'kkal dikonsumsi'),
              ),
              Container(width: 1, height: 46, color: Colors.white24),
              const SizedBox(width: 19),
              Expanded(
                child: _heroStat(
                  formatNumber(dayProtein(today), fractionDigits: 1),
                  'gram protein',
                ),
              ),
            ]),
            if (hasMissingNutrition(today)) ...[
              const SizedBox(height: 14),
              const Text('Ada nutrisi yang tidak tersedia; total hanya estimasi parsial.',
                  style: TextStyle(color: Color(0xFFDAEEE1), fontSize: 11)),
            ],
          ]),
        ),
        const SizedBox(height: 19),
        InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: openSearch,
          child: AppCard(
            color: const Color(0xFFFFF4E6),
            child: Row(children: [
              const CircleAvatar(
                radius: 25,
                backgroundColor: Color(0xFFFFE3C3),
                child: Icon(Icons.add_rounded, color: Color(0xFFA7631B), size: 29),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Catat makanan baru',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                  SizedBox(height: 4),
                  Text('Cari makanan atau tambahkan manual',
                      style: TextStyle(color: AppColors.secondary, fontSize: 12)),
                ]),
              ),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: Color(0xFFA7631B), size: 16),
            ]),
          ),
        ),
        const SizedBox(height: 29),
        SectionHeading(
          title: 'Terakhir dicatat',
          note: 'Makanan yang kamu konsumsi hari ini',
          trailing: TextButton(
            onPressed: openLog,
            child: const Text('Lihat semua'),
          ),
        ),
        const SizedBox(height: 13),
        if (recent.isEmpty)
          EmptyState(
            icon: Icons.no_meals_outlined,
            title: 'Belum ada catatan hari ini',
            description: 'Mulai dari makanan pertamamu hari ini.',
            action: FilledButton.icon(
              onPressed: openSearch,
              icon: const Icon(Icons.search_rounded),
              label: const Text('Cari makanan'),
            ),
          )
        else
          ...recent.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AppCard(
                  padding: const EdgeInsets.all(15),
                  child: Row(children: [
                    const CircleAvatar(
                      backgroundColor: AppColors.softGreen,
                      child: Icon(Icons.check_rounded, color: AppColors.green),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(entry.product.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                        Text('${entry.grams} g • ${formatNumber(entry.calories)} kkal',
                            style: const TextStyle(
                                fontSize: 12, color: AppColors.secondary)),
                      ]),
                    ),
                  ]),
                ),
              )),
        const SizedBox(height: 22),
        const Text('Sumber nutrisi: Open Food Facts dan input pengguna.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.secondary, fontSize: 11)),
      ],
    );
  }

  Widget _heroStat(String number, String subtitle) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(number,
              style: const TextStyle(
                  color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
          const SizedBox(height: 5),
          Text(subtitle,
              style: const TextStyle(color: Color(0xFFD7F1E0), fontSize: 12)),
        ],
      );
}
