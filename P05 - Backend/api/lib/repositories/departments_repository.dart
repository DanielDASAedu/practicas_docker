import 'package:postgres/postgres.dart';

import '../database/postgres/postgres_database.dart';

import '../models/department.dart';

class DepartmentsRepository {
  final PostgresDatabase _database;

  DepartmentsRepository(this._database);

  Future<List<Department>> findAll() async {
    final result = await _database.pool.execute('''
      SELECT id, name, localization
      FROM public.departments
      ORDER BY id
      ''');

    return [for (final row in result) Department.fromMap(row.toColumnMap())];
  }

  Future<Department?> findById(int id) async {
     final result = await _database.pool.execute(
      Sql.named('''
      SELECT id, name, localization
        FROM public.departments
        WHERE id = @id
        '''),
      parameters: {'id': id},
    );

    if (result.isEmpty) {
      return null;
    }

    return Department.fromMap(result.first.toColumnMap());
  }

  Future<Department> create({required String name, required String localization}) async {
       final result = await _database.pool.execute(
       Sql.named('''
        INSERT INTO public.departments (name, localization)
        VALUES (@name, @localization)
        RETURNING id, name, localization
        '''),
      parameters: {'name': name, 'localization': localization},
    );

    return Department.fromMap(result.first.toColumnMap());
  }

    Future<Department?> update({
    required int id,
    required String name,
    required String localization,
  }) async {
    final result = await _database.pool.execute(
       Sql.named('''
        UPDATE public.departments
        SET name = @name,
            localization = @localization
        WHERE id = @id
        RETURNING id, name, localization
        '''),
      parameters: {'id': id, 'name': name, 'localization': localization},
    );

    if (result.isEmpty) {
      return null;
    }

    return Department.fromMap(result.first.toColumnMap());
  }
}
