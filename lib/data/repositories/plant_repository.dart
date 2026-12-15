import '../models/plant.dart';

class PlantRepository {
  PlantRepository(List<Plant> plants) : _plants = List<Plant>.of(plants);

  factory PlantRepository.sample() {
    final now = DateTime.now();
    DateTime daysAgo(int days) => now.subtract(Duration(days: days));

    return PlantRepository(<Plant>[
      Plant(
        id: 'monstera',
        name: 'Monstera',
        species: 'Monstera deliciosa',
        kind: PlantKind.monstera,
        room: 'Living room',
        sunlight: Sunlight.bright,
        waterEveryDays: 7,
        lastWatered: daysAgo(9),
        notes: 'Wipe the leaves once a week so the fenestrations stay clean. '
            'Rotate the pot a quarter turn at each watering.',
      ),
      Plant(
        id: 'fern',
        name: 'Boston Fern',
        species: 'Nephrolepis exaltata',
        kind: PlantKind.fern,
        room: 'Bathroom',
        sunlight: Sunlight.medium,
        waterEveryDays: 4,
        lastWatered: daysAgo(5),
        notes:
            'Loves the steam from the shower. Keep the soil damp, never soggy.',
      ),
      Plant(
        id: 'basil',
        name: 'Basil',
        species: 'Ocimum basilicum',
        kind: PlantKind.basil,
        room: 'Kitchen',
        sunlight: Sunlight.bright,
        waterEveryDays: 3,
        lastWatered: daysAgo(4),
        notes:
            'Pinch the top leaves often to keep it bushy and stop it flowering.',
      ),
      Plant(
        id: 'peace-lily',
        name: 'Peace Lily',
        species: 'Spathiphyllum wallisii',
        kind: PlantKind.peaceLily,
        room: 'Bedroom',
        sunlight: Sunlight.low,
        waterEveryDays: 6,
        lastWatered: daysAgo(5),
        notes:
            'Droops dramatically when thirsty, and recovers within an hour of watering.',
      ),
      Plant(
        id: 'snake-plant',
        name: 'Snake Plant',
        species: 'Dracaena trifasciata',
        kind: PlantKind.snakePlant,
        room: 'Hallway',
        sunlight: Sunlight.low,
        waterEveryDays: 18,
        lastWatered: daysAgo(6),
        notes:
            'Happiest when left alone. Let the soil dry out completely between waterings.',
      ),
      Plant(
        id: 'cactus',
        name: 'Golden Barrel',
        species: 'Echinocactus grusonii',
        kind: PlantKind.cactus,
        room: 'Balcony',
        sunlight: Sunlight.bright,
        waterEveryDays: 21,
        lastWatered: daysAgo(12),
        notes:
            'Full sun and very little water. Cut watering to once a month in winter.',
      ),
    ]);
  }

  final List<Plant> _plants;

  List<Plant> get plants => List<Plant>.unmodifiable(_plants);

  int get plantsNeedingWater =>
      _plants.where((plant) => plant.needsWater).length;

  int get plantCount => _plants.length;

  Plant? byId(String id) {
    for (final plant in _plants) {
      if (plant.id == id) return plant;
    }
    return null;
  }

  void water(String id) {
    final index = _plants.indexWhere((plant) => plant.id == id);
    if (index == -1) return;
    _plants[index] = _plants[index].copyWith(lastWatered: DateTime.now());
  }

  void reset() {
    _plants
      ..clear()
      ..addAll(PlantRepository.sample().plants);
  }
}
