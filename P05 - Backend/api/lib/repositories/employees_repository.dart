import '../models/employee.dart';

class EmployeesRepository {
  final List<Employee> _employees = [
    const Employee(
      id: 1,
      name: 'Daniel',
      deptId: 1
    ),
    const Employee(
      id: 2,
      name: 'María',
      deptId:2
    ),
  ];

  int _nextId = 3;

  // Obtener todos los usuarios.
  List<Employee> findAll() {
    return List.unmodifiable(_employees);
  }

  Employee? findById(int id) {
    for (final employee in _employees) {
      if (employee.id == id) {
        return employee;
      }
    }

    return null;
  }

  Employee create({
    required String name,
    required int deptId,
  }) {
    final employee = Employee(
      id: _nextId++,
      name: name,
      deptId: deptId,
    );

    _employees.add(employee);

    return employee;
  }
}