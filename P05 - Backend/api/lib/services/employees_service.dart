import 'package:backend_docker_api/services/departments_service.dart';

import '../models/employee.dart';
import '../repositories/employees_repository.dart';

class EmployeesService {
  final EmployeesRepository _repository;
  final DepartmentsService _departmentsService;

  EmployeesService(this._repository, this._departmentsService);

  Future<List<Employee>> getAllEmployees() {
    return _repository.findAll();
  }

  Future<Employee?> getEmployeeById(int id) {
    return _repository.findById(id);
  }

  Future<Employee> createEmployee({
    required String name,
    required String job,
    required int deptId,
  }) {
    final cleanName = _validateName(name);
    final cleanJob = _validateName(job);
    _validateDeptId(deptId);

    return _repository.create(name: cleanName, job: cleanJob, deptId: deptId);
  }

  Future<Employee?> updateEmployee({
    required int id,
    required String name,
    required String job,
    required int deptId,
  }) {
    final cleanName = _validateName(name);
    final cleanJob = _validateName(job);
    _validateDeptId(deptId);
    

    return _repository.update(id: id,name: cleanName, job: cleanJob, deptId: deptId);
  }

  // Validar y normalizar el nombre.
  String _validateName(String name) {
    final cleanName = name.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre es obligatorio.');
    }

    if (cleanName.length > 100) {
      throw ArgumentError('El nombre no puede superar los 100 caracteres.');
    }

    return cleanName;
  }

  void _validateDeptId(int id) async {
    if (id <= 0) {
      throw ArgumentError('El identificador debe ser un número positivo.');
    }
    if (await _departmentsService.getDepartmentById(id) == null) {
      throw ArgumentError('El número de departamento no existe.');
    }
  }
}
