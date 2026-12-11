class Department {
  final int id;
  final String name;
  final String localization;

  const Department({
    required this.id,
    required this.name,
    required this.localization,
  });

  

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'localization': localization,
    };
  }

    factory Department.fromMap(Map<String, dynamic> map) {
    return Department(
      id: (map['id'] as num).toInt(),
      name: map['name'] as String,
      localization: map['localization'] as String,
    );
  }
}