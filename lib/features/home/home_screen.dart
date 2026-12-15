import 'package:flutter/material.dart';

import '../../core/app_scope.dart';
import '../../core/utils/formatting.dart';
import '../../data/models/plant.dart';
import '../plant_detail/plant_detail_screen.dart';
import 'widgets/plant_card.dart';
import 'widgets/summary_card.dart';

enum GardenFilter { all, needsWater, happy }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  GardenFilter _filter = GardenFilter.all;

  List<Plant> _visible(List<Plant> plants) {
    switch (_filter) {
      case GardenFilter.all:
        return plants;
      case GardenFilter.needsWater:
        return plants.where((plant) => plant.needsWater).toList();
      case GardenFilter.happy:
        return plants.where((plant) => !plant.needsWater).toList();
    }
  }

  Plant? _nextUp(List<Plant> plants) {
    final upcoming = plants.where((plant) => !plant.needsWater).toList()
      ..sort(
        (a, b) => a.daysUntilWatering.compareTo(b.daysUntilWatering),
      );
    return upcoming.isEmpty ? null : upcoming.first;
  }

  void _openPlant(Plant plant) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PlantDetailScreen(plantId: plant.id),
      ),
    );
  }

  void _water(Plant plant) {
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
    final state = AppScope.of(context);
    final plants = state.plants.plants;
    final visible = _visible(plants);
    final next = _nextUp(plants);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: <Widget>[
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(
                child: _Greeting(name: state.userName),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              sliver: SliverToBoxAdapter(
                child: SummaryCard(
                  plantsNeedingWater: state.plants.plantsNeedingWater,
                  totalPlants: state.plants.plantCount,
                  nextPlantName: next?.name,
                  nextPlantLabel: next == null
                      ? null
                      : Formatting.wateringLabel(next.daysUntilWatering),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 4),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Your plants',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      Formatting.plantCountLabel(plants.length),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color:
                                Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: _Filters(
                  filter: _filter,
                  needsWaterCount: state.plants.plantsNeedingWater,
                  totalCount: plants.length,
                  onChanged: (value) => setState(() => _filter = value),
                ),
              ),
            ),
            if (visible.isEmpty)
              const SliverToBoxAdapter(child: _NothingHere())
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final Plant plant = visible[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: PlantCard(
                          plant: plant,
                          onTap: () => _openPlant(plant),
                          onWater: () => _water(plant),
                        ),
                      );
                    },
                    childCount: visible.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final trimmed = name.trim();
    final initial =
        trimmed.isEmpty ? 'V' : trimmed.substring(0, 1).toUpperCase();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Formatting.greeting(DateTime.now()),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                name,
                style: theme.textTheme.headlineMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                Formatting.fullDate(DateTime.now()),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        CircleAvatar(
          radius: 26,
          backgroundColor: theme.colorScheme.primaryContainer,
          child: Text(
            initial,
            style: theme.textTheme.titleLarge?.copyWith(
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
      ],
    );
  }
}

class _Filters extends StatelessWidget {
  const _Filters({
    required this.filter,
    required this.needsWaterCount,
    required this.totalCount,
    required this.onChanged,
  });

  final GardenFilter filter;
  final int needsWaterCount;
  final int totalCount;
  final ValueChanged<GardenFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip('All ($totalCount)', GardenFilter.all, filter, onChanged),
          const SizedBox(width: 8),
          _chip('Needs water ($needsWaterCount)', GardenFilter.needsWater,
              filter, onChanged),
          const SizedBox(width: 8),
          _chip(
            'Happy (${totalCount - needsWaterCount})',
            GardenFilter.happy,
            filter,
            onChanged,
          ),
        ],
      ),
    );
  }

  Widget _chip(
    String label,
    GardenFilter value,
    GardenFilter current,
    ValueChanged<GardenFilter> onChanged,
  ) {
    return ChoiceChip(
      label: Text(label),
      selected: current == value,
      showCheckmark: false,
      onSelected: (selected) {
        if (selected) onChanged(value);
      },
    );
  }
}

class _NothingHere extends StatelessWidget {
  const _NothingHere();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 48),
      child: Column(
        children: [
          Icon(
            Icons.spa_outlined,
            size: 48,
            color: theme.colorScheme.primary.withOpacity(0.6),
          ),
          const SizedBox(height: 16),
          Text(
            'Nothing here right now',
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Switch the filter to see the rest of your garden.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
