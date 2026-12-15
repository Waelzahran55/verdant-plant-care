enum PlantKind { monstera, fern, cactus, snakePlant, peaceLily, basil }

enum Sunlight { low, medium, bright }

class Plant {
  const Plant({
    required this.id,
    required this.name,
    required this.species,
    required this.kind,
    required this.room,
    required this.sunlight,
    required this.waterEveryDays,
    required this.lastWatered,
    this.notes = '',
  });

  final String id;
  final String name;
  final String species;
  final PlantKind kind;
  final String room;
  final Sunlight sunlight;
  final int waterEveryDays;
  final DateTime lastWatered;
  final String notes;

  DateTime get nextWatering => lastWatered.add(Duration(days: waterEveryDays));

  int get daysSinceWatered {
    final days = DateTime.now().difference(lastWatered).inDays;
    return days < 0 ? 0 : days;
  }

  int get daysUntilWatering => waterEveryDays - daysSinceWatered;

  bool get needsWater => daysUntilWatering <= 0;

  double get hydration =>
      (1 - (daysSinceWatered / waterEveryDays)).clamp(0.0, 1.0).toDouble();

  Plant copyWith({DateTime? lastWatered}) {
    return Plant(
      id: id,
      name: name,
      species: species,
      kind: kind,
      room: room,
      sunlight: sunlight,
      waterEveryDays: waterEveryDays,
      lastWatered: lastWatered ?? this.lastWatered,
      notes: notes,
    );
  }
}
