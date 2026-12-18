import 'dart:io';

import 'package:backend_docker_api/utils/json_body_result.dart';
import 'package:postgres/postgres.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/employees_service.dart';
import '../utils/json_response.dart';

void registerEmployeeRoutes(Router router, EmployeesService service) {
  router.get('/api/employees', (Request request) async {
    try {
      final employees = await service.getAllEmployees();

      return jsonResponse({
        'total': employees.length,
        'data': employees.map((employee) => employee.toJson()).toList(),
      });
    } catch (error) {
      return _handleError(error);
    }
  });

  router.get('/api/employees/<id>', (Request request, String id) async {
    final employeeId = int.tryParse(id);

    if (employeeId == null) {
      return jsonResponse({
        'error': 'El identificador no es válido.',
      }, statusCode: 400);
    }

    try {
      final employee = await service.getEmployeeById(employeeId);

      if (employee == null) {
        return jsonResponse({
          'error': 'Empleado no encontrado.',
        }, statusCode: 404);
      }

      return jsonResponse({'data': employee.toJson()});
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    } catch (error) {
      return _handleError(error);
    }
  });

  router.post('/api/employees', (Request request) async {
    final parsed = await readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final name = body['name'];
    final job = body['job'];
    final deptId = int.tryParse(body['dept_id'].toString());

    if (name is! String || job is! String || deptId == null) {
      return jsonResponse({
        'error': 'Los campos name, job, dept_id son obligatorios.',
      }, statusCode: 400);
    }

    try {
      final employee = await service.createEmployee(
        name: name,
        job: job,
        deptId: deptId,
      );

      return jsonResponse(
        {'data': employee.toJson()},
        statusCode: 201,
        headers: {'location': '/api/employees/${employee.id}'},
      );
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    }
  });

  router.put('/api/employees/<id>', (Request request, String id) async {
    final employeeId = int.tryParse(id);

    if (employeeId == null) {
      return jsonResponse({
        'error': 'El identificador no es válido.',
      }, statusCode: 400);
    }

    final parsed = await readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final name = body['name'];
    final job = body['job'];
    final deptId = int.tryParse(body['dept_id'].toString());

    if (name is! String || job is! String || deptId == null) {
      return jsonResponse({
        'error': 'Los campos name, job, dept_id son obligatorios.',
      }, statusCode: 400);
    }

    try {
      final employee = await service.updateEmployee(
        id: employeeId,
        name: name,
        job: job,
        deptId: deptId
      );

      if (employee == null) {
        return jsonResponse({
          'error': 'Empleado no encontrado.',
        }, statusCode: 404);
      }

      return jsonResponse({'data': employee.toJson()});
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    } catch (error) {
      return _handleError(error);
    }
  });
}

// ===================================
// GESTIÓN DE ERRORES
// ===================================

Response _handleError(Object error) {
  stderr.writeln('Error en EmployeesRepository/EmployeesService: $error');

  // Correo electrónico duplicado.
  if (error is ServerException && error.code == '23505') {
    return jsonResponse({'error': 'Ya existe el empleado.'}, statusCode: 409);
  }

  // Error interno.
  return jsonResponse({
    'error': 'Error interno del servidor.',
  }, statusCode: 500);
}
