import '../models/department.dart';
import '../repositories/departments_repository.dart';

class DepartmentsService {
  final DepartmentsRepository _repository;

  DepartmentsService(this._repository);

  List<Department> getAllDepartments() {
    return _repository.findAll();
  }

  Department? getDepartmentById(int id) {
    return _repository.findById(id);
  }

  Department createDepartment({
    required String name,
    required String localization,
  }) {
    final cleanName = name.trim();
    final cleanLocalization = localization.trim();


    if (cleanName.isEmpty) {
      throw ArgumentError('El nombre de departamento es obligatorio.');
    }

    if (cleanLocalization.isEmpty) {
      throw ArgumentError('La localización es obligatorio.');
    }


    return _repository.create(
      name: cleanName,
      localization: cleanLocalization,
    );
  }
}