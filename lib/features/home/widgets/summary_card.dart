import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    super.key,
    required this.plantsNeedingWater,
    required this.totalPlants,
    this.nextPlantName,
    this.nextPlantLabel,
  });

  final int plantsNeedingWater;
  final int totalPlants;
  final String? nextPlantName;
  final String? nextPlantLabel;

  @override
  Widget build(BuildContext context) {
    final allHappy = plantsNeedingWater == 0;
    final ratio = totalPlants == 0
        ? 1.0
        : (totalPlants - plantsNeedingWater) / totalPlants;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppTheme.heroGradient,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                allHappy
                    ? Icons.check_circle_outline
                    : Icons.water_drop_outlined,
                color: Colors.white,
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  allHappy
                      ? 'Every plant is happy'
                      : '$plantsNeedingWater of $totalPlants need water',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            allHappy
                ? 'Nothing to do today. Enjoy the view.'
                : 'Water them today and the countdown resets.',
            style: TextStyle(
              color: Colors.white.withOpacity(0.86),
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: ratio.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.white.withOpacity(0.24),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          if (nextPlantName != null) ...<Widget>[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.schedule, size: 16, color: Colors.white),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      nextPlantLabel == null
                          ? 'Next: $nextPlantName'
                          : 'Next: $nextPlantName - $nextPlantLabel',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
