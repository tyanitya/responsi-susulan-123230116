class Spell {
  final String spell;
  final String use;

  Spell({required this.spell, required this.use});

  factory Spell.fromJson(Map<String, dynamic> json) {
    return Spell(
      spell: json['spell'] ?? '',
      use: json['use'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'spell': spell,
        'use': use,
      };
}