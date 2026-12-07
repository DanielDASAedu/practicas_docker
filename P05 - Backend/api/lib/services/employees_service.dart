import '../models/employee.dart';
import '../repositories/employees_repository.dart';
import '../services/departments_service.dart';

class EmployeesService {
  final EmployeesRepository _repository;
  final DepartmentsService _departmentsService;

  EmployeesService(this._repository, this._departmentsService);

  List<Employee> getAllEmployees() {
    return _repository.findAll();
  }

  Employee? getEmployeeById(int id) {
    return _repository.findById(id);
  }

  Employee createEmployee({
    required String name,
    required int deptId,
  }) {
    final cleanName = name.trim();

    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre es obligatorio.');
    }
  
    if (_departmentsService.getDepartmentById(deptId) == null) {
      throw ArgumentError('El número de departamento no existe.');
    }


    return _repository.create(
      name: cleanName,
      deptId: deptId,
    );
  }
}