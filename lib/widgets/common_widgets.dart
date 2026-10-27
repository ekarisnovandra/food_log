import 'package:flutter/material.dart';

import '../models/food_product.dart';
import '../theme/app_theme.dart';
import '../utils/food_helpers.dart';

class PageHeader extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  const PageHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(eyebrow.toUpperCase(),
              style: const TextStyle(
                color: AppColors.green,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              )),
          const SizedBox(height: 7),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(subtitle,
              style: const TextStyle(color: AppColors.secondary, height: 1.45)),
        ],
      );
}

class FoodCard extends StatelessWidget {
  final FoodProduct product;
  final VoidCallback? onAdd;
  const FoodCard({super.key, required this.product, this.onAdd});

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 66,
                height: 66,
                child: ColoredBox(
                  color: AppColors.softGreen,
                  child: product.imageUrl == null
                      ? const Icon(Icons.lunch_dining_rounded,
                          color: AppColors.green, size: 30)
                      : Image.network(
                          product.imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Icon(Icons.lunch_dining_rounded,
                                  color: AppColors.green, size: 30),
                        ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(product.brand,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: AppColors.secondary, fontSize: 12)),
                  const SizedBox(height: 6),
                  Wrap(spacing: 8, runSpacing: 4, children: [
                    Text(
                      product.caloriesPer100g == null
                          ? 'Kalori —'
                          : '${formatNumber(product.caloriesPer100g!)} kkal',
                      style: const TextStyle(
                          color: AppColors.green,
                          fontWeight: FontWeight.w800,
                          fontSize: 12),
                    ),
                    Text(
                      product.proteinPer100g == null
                          ? 'Protein —'
                          : '${formatNumber(product.proteinPer100g!, fractionDigits: 1)} g protein',
                      style: const TextStyle(
                          color: AppColors.secondary, fontSize: 12),
                    ),
                  ]),
                ],
              ),
            ),
            const SizedBox(width: 5),
            IconButton.filled(
              tooltip: 'Tambah ke catatan',
              style: IconButton.styleFrom(backgroundColor: AppColors.green),
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
      );
}

class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding: padding,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.line.withValues(alpha: .70)),
        ),
        child: child,
      );
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Widget? action;
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.action,
  });

  @override
  Widget build(BuildContext context) => AppCard(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 28),
        child: Column(children: [
          CircleAvatar(
            radius: 32,
            backgroundColor: AppColors.softGreen,
            child: Icon(icon, color: AppColors.green, size: 31),
          ),
          const SizedBox(height: 13),
          Text(title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 7),
          Text(description,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.secondary, height: 1.4)),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ]),
      );
}

class SectionHeading extends StatelessWidget {
  final String title;
  final String? note;
  final Widget? trailing;
  const SectionHeading({super.key, required this.title, this.note, this.trailing});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                if (note != null) ...[
                  const SizedBox(height: 2),
                  Text(note!,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.secondary)),
                ],
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      );
}
