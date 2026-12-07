import '../models/department.dart';

class DepartmentsRepository {
  final List<Department> _departments = [
    const Department(
      id: 1,
      name: 'Informática',
      localization: 'Alicante'
    ),
    const Department(
      id: 2,
      name: 'Recursos Humanos',
      localization: 'Madrid'
    ),
  ];

  int _nextId = 3;

  List<Department> findAll() {
    return List.unmodifiable(_departments);
  }

  Department? findById(int id) {
    for (final department in _departments) {
      if (department.id == id) {
        return department;
      }
    }

    return null;
  }

  Department create({
    required String name,
    required String localization,
  }) {
    final department = Department(
      id: _nextId++,
      name: name,
      localization: localization,
    );

    _departments.add(department);

    return department;
  }
}