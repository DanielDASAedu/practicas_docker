import '../models/department.dart';
import '../repositories/departments_repository.dart';

class DepartmentsService {
  final DepartmentsRepository _repository;

  DepartmentsService(this._repository);

  Future<List<Department>> getAllDepartments() {
    return _repository.findAll();
  }

  Future<Department?> getDepartmentById(int id) {
    return _repository.findById(id);
  }

  Future<Department> createDepartment({
    required String name,
    required String localization,
  }) {
    final cleanName = _validateName(name);
    final cleanLocalization = _validateName(localization);

    return _repository.create(
      name: cleanName,
      localization: cleanLocalization,
    );
  }

  Future<Department?> updateDepartment({
    required int id,
    required String name,
    required String localization,
  }) async {
    _validateId(id);

    final cleanName = _validateName(name);
    final cleanLocalization = _validateName(localization);

    return _repository.update(id: id, name: cleanName, localization: cleanLocalization);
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

    void _validateId(int id) async {
    if (id <= 0) {
      throw ArgumentError('El identificador debe ser un número positivo.');
    }
  }

  
}