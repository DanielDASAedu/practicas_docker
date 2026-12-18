import 'package:postgres/postgres.dart';

import '../models/employee.dart';
import '../database/postgres/postgres_database.dart';

class EmployeesRepository {
  final PostgresDatabase _database;

  EmployeesRepository(this._database);

  // Obtener todos los usuarios.
  Future<List<Employee>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT id, name, job, dept_id
      FROM public.employees
      ORDER BY id
      ''');

    return [for (final row in result) Employee.fromMap(row.toColumnMap())];
  }

  Future<Employee?> findById(int id) async {
    final result = await _database.pool.execute(
      Sql.named('''
        SELECT id, name, job, dept_id
        FROM public.employees
        WHERE id = @id
        '''),
      parameters: {'id': id},
    );

    if (result.isEmpty) {
      return null;
    }

    return Employee.fromMap(result.first.toColumnMap());
  }

  Future<Employee> create({
    required String name,
    required String job,
    required int deptId,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        INSERT INTO public.employees (name, job, dept_id)
        VALUES (@name, @job,@deptId)
        RETURNING id, name, job, dept_id
        '''),
      parameters: {'name': name, 'job': job, 'deptId': deptId},
    );

    return Employee.fromMap(result.first.toColumnMap());
  }

  Future<Employee?> update({
    required int id,
    required String name,
    required String job,
    required int deptId,
  }) async {
    final result = await _database.pool.execute(
      Sql.named('''
        UPDATE public.employees
        SET name = @name,
            job = @job,
            dept_id = @deptId
        WHERE id = @id
        RETURNING id, name, job, dept_id
        '''),
      parameters: {'id': id, 'name': name, 'job': job, 'deptId': deptId},
    );

    if (result.isEmpty) {
      return null;
    }

    return Employee.fromMap(result.first.toColumnMap());
  }
}
