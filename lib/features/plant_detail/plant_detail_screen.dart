import 'package:flutter/material.dart';

import '../../core/app_scope.dart';
import '../../core/utils/formatting.dart';
import '../../data/models/plant.dart';
import '../home/widgets/plant_art.dart';

class PlantDetailScreen extends StatelessWidget {
  const PlantDetailScreen({super.key, required this.plantId});

  final String plantId;

  @override
  Widget build(BuildContext context) {
    final plant = AppScope.of(context).plants.byId(plantId);
    if (plant == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Plant')),
        body: const Center(
          child: Text('This plant is no longer in your garden.'),
        ),
      );
    }
    return _PlantDetailView(plant: plant);
  }
}

class _PlantDetailView extends StatelessWidget {
  const _PlantDetailView({required this.plant});

  final Plant plant;

  void _water(BuildContext context) {
    AppScope.of(context).water(plant);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            '${plant.name} watered. Next drink in ${plant.waterEveryDays} days.',
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final gradient = PlantArt.gradient(plant.kind);

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 230,
            pinned: true,
            backgroundColor: scheme.surface,
            foregroundColor: Colors.white,
            leading: const _BackButton(),
            flexibleSpace: FlexibleSpaceBar(
              background: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: gradient,
                  ),
                ),
                child: SafeArea(
                  bottom: false,
                  child: Align(
                    alignment: Alignment.center,
                    child: Icon(
                      PlantArt.icon(plant.kind),
                      size: 96,
                      color: Colors.white.withOpacity(0.92),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plant.name, style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(
                    plant.species,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  _WaterStatus(plant: plant),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _Fact(
                          icon: Icons.meeting_room_outlined,
                          label: 'Room',
                          value: plant.room,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _Fact(
                          icon: PlantArt.sunlightIcon(plant.sunlight),
                          label: 'Light',
                          value: PlantArt.sunlightLabel(plant.sunlight),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _Fact(
                          icon: Icons.autorenew,
                          label: 'Watering cycle',
                          value: 'Every ${plant.waterEveryDays} days',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _Fact(
                          icon: Icons.event_outlined,
                          label: 'Next watering',
                          value: Formatting.shortDate(plant.nextWatering),
                        ),
                      ),
                    ],
                  ),
                  if (plant.notes.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 22),
                    Text('Care notes', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: scheme.secondaryContainer.withOpacity(0.45),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        plant.notes,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 28),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: FilledButton.icon(
          onPressed: () => _water(context),
          icon: const Icon(Icons.water_drop_outlined),
          label: Text(
            plant.needsWater ? 'Mark as watered' : 'Watered again',
          ),
        ),
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        color: Colors.black.withOpacity(0.22),
        shape: const CircleBorder(),
        child: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
    );
  }
}

class _WaterStatus extends StatelessWidget {
  const _WaterStatus({required this.plant});

  final Plant plant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final thirsty = plant.needsWater;
    final accent = thirsty ? scheme.error : scheme.primary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.water_drop, size: 18, color: accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  Formatting.wateringLabel(plant.daysUntilWatering),
                  style: theme.textTheme.titleMedium?.copyWith(color: accent),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Last watered ${Formatting.shortDate(plant.lastWatered)} '
            '(${plant.daysSinceWatered} days ago)',
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: plant.hydration,
              minHeight: 8,
              backgroundColor: scheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(height: 10),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
