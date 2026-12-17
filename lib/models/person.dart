class Person {
  final String name;
  final int? height; // cm
  final int? mass; // kg
  final String hairColor;
  final String skinColor;
  final String eyeColor;
  final String birthYear;
  final String gender;
  final int filmCount;
  final int starshipCount;
  final int vehicleCount;

  const Person({
    required this.name,
    this.height,
    this.mass,
    required this.hairColor,
    required this.skinColor,
    required this.eyeColor,
    required this.birthYear,
    required this.gender,
    required this.filmCount,
    required this.starshipCount,
    required this.vehicleCount,
  });

  // Angka dikirim sebagai String, kadang memakai koma ("1,358") atau "unknown".
  static int? _toInt(dynamic v) {
    final d = double.tryParse('$v'.replaceAll(',', ''));
    return d?.round();
  }

  static int _len(dynamic v) => (v as List?)?.length ?? 0;

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      name: (json['name'] ?? 'unknown').toString().trim(),
      height: _toInt(json['height']),
      mass: _toInt(json['mass']),
      hairColor: (json['hair_color'] ?? 'unknown').toString().trim(),
      skinColor: (json['skin_color'] ?? 'unknown').toString().trim(),
      eyeColor: (json['eye_color'] ?? 'unknown').toString().trim(),
      birthYear: (json['birth_year'] ?? 'unknown').toString().trim(),
      gender: (json['gender'] ?? 'unknown').toString().trim(),
      filmCount: _len(json['films']),
      starshipCount: _len(json['starships']),
      vehicleCount: _len(json['vehicles']),
    );
  }
}
