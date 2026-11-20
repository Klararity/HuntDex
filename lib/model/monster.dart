class Monster {

  final int idMonster;
  final String name;
  final String type;
  final String species;
  final String description;
  final String imagePath;
  final String imagePathIcon;
  final String element;
  final List<String> elementsIcon;
  final String location;
  final String weakness;
  final String resistance;
  final String rewards;
  final String ailment;
  final String recovery;
  final String protection;

  const Monster({
    required this.idMonster,
    required this.name,
    required this.type,
    required this.species,
    required this.description,
    required this.imagePath,
    required this.imagePathIcon,
    this.element = '-',
    required this.elementsIcon,
    required this.location,
    required this.weakness,
    this.resistance = '-',
    this.rewards = '-',
    this.ailment = '-',
    this.recovery = '-',
    this.protection = '-',
  });

  factory Monster.fromJson(Map<String, dynamic> json) {
    return Monster(
      idMonster: json['id_monster'],
      name: json['name'],
      type: json['type'],
      species: json['species'],
      description: json['description'],
      imagePath: json['image_path'],
      imagePathIcon: json['image_path_icon'],
      element: json['element'],
      elementsIcon: List<String>.from(json['elements_icon']),
      location: json['location'],
      weakness: json['weakness'],
      resistance: json['resistance'],
      rewards: json['rewards'],
      ailment: json['ailment'],
      recovery: json['recovery'],
      protection: json['protection'],
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Monster &&
          runtimeType == other.runtimeType &&
          idMonster == other.idMonster;

  @override
  int get hashCode => idMonster.hashCode;
}

final List<Monster> dummyMonsters = [
  const Monster(
    idMonster: 1,
    name: 'Anjanath',
    type: 'Large Monster',
    species: 'BRUTE WYVERN',
    description:
        'Anjanath is a Large Monster in Monster Hunter World (MHW). アンジャナフ (Anjanafu) in Japanese. Anjanath is a large and aggressive monster that can be found in the Ancient Forest and the Wildspire Waste, where it actively patrols in search of its favorite prey, the Aptonoth. Hunters encounter this creature in various quests across low, high, and master ranks, such as The Encroaching Anjanath and Anjanath Antics. Known for its territorial behavior, Anjanath engages in turf wars with other powerful monsters like Rathalos, Great Jagras, and Tobi-Kadachi.',
    imagePath: 'assets/images/monsters/Anjanath.webp',
    imagePathIcon: 'assets/images/icon/AnjanathIcon.webp',
    element: 'Fire',
    elementsIcon: [
      'assets/images/icon/Fire.webp',
    ],
    location: 'Ancient Forest (Zone 1-14), Wildspire Waste (Zone 1-12)',
    weakness: 'Water (★★★), Thunder (★★)',
    resistance: 'Fire',
    rewards: 'Anjanath Fang, Scale, Pelt (Carve / Break Head)',
    ailment: 'Fireblight',
    recovery: 'Roll 3x or use a Nulberry',
    protection: 'Fire Resistance Skill, Fireproof Mantle',
  ),
];
