class WishlistItem {
  final String monsterName;
  final String materialName;
  final String condition;
  bool isCompleted;

  WishlistItem({
    required this.monsterName,
    required this.materialName,
    this.condition = 'Target Reward',
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'monsterName': monsterName,
      'materialName': materialName,
      'condition': condition,
      'isCompleted': isCompleted,
    };
  }

  factory WishlistItem.fromJson(Map<String, dynamic> json) {
    return WishlistItem(
      monsterName: json['monsterName'] ?? '',
      materialName: json['materialName'] ?? '',
      condition: json['condition'] ?? 'Target Reward',
      isCompleted: json['isCompleted'] ?? false,
    );
  }
}

final List<WishlistItem> initialWishlist = [
  WishlistItem(
    monsterName: 'Anjanath',
    materialName: 'Anjanath Fang',
    condition: 'Break Head / Carve',
    isCompleted: false,
  ),
  WishlistItem(
    monsterName: 'Vaal Hazak',
    materialName: 'Vaal Hazak Membrane',
    condition: 'Break Wings / Carve',
    isCompleted: false,
  ),
  WishlistItem(
    monsterName: "Xeno'jiiva",
    materialName: "Xeno'jiiva Horn",
    condition: 'Break Head (Twice)',
    isCompleted: false,
  ),
];
