class User {
  final int id;
  final String name;
  final String email;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
  });

  // Construir un usuario a partir de un registro de PostgreSQL.


  // Convertir el usuario en un objeto JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }
   factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: (map['id'] as num).toInt(),
      name: map['name'] as String,
      email: map['localization'] as String,
      createdAt: map['created_at'] as DateTime,

    );
  }
}

// // Convertir el valor recibido de la base de datos en DateTime.
// DateTime _parseDateTime(Object? value) {
//   if (value is DateTime) {
//     return value.toUtc();
//   }

//   if (value is String) {
//     return DateTime.parse(value).toUtc();
//   }

//   throw FormatException('Fecha de creación no válida: $value');
// }
