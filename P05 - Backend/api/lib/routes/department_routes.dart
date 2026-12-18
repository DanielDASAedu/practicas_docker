import 'dart:io';

import 'package:postgres/postgres.dart';

import '../services/departments_service.dart';

import '../utils/json_response.dart';

import 'package:backend_docker_api/utils/json_body_result.dart';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';



void registerDepartmentRoutes(Router router, DepartmentsService service) {
  router.get('/api/departments', (Request request) async {
    try {
      final departments = await service.getAllDepartments();

      return jsonResponse({
        'total': departments.length,
        'data': departments.map((department) => department.toJson()).toList(),
      });
    } catch (error) {
      return _handleError(error);
    }
  });

  router.get('/api/departments/<id>', (Request request, String id) async {
    final departmentId = int.tryParse(id);

    if (departmentId == null) {
      return jsonResponse({
        'error': 'El identificador no es válido.',
      }, statusCode: 400);
    }

    try {
      final department = await service.getDepartmentById(departmentId);

      if (department == null) {
        return jsonResponse({
          'error': 'Departamento no encontrado.',
        }, statusCode: 404);
      }

      return jsonResponse({'data': department.toJson()});
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    } catch (error) {
      return _handleError(error);
    }
  });

  router.post('/api/departments', (Request request) async {
    final parsed = await readJsonBody(request);

    if (parsed.errorResponse != null) {
      return parsed.errorResponse!;
    }

    final body = parsed.data!;

    final name = body['name'];
    final localization = body['localization'];

    if (name is! String || localization is! String) {
      return jsonResponse({
        'error': 'Los campos name y localization son obligatorios.',
      }, statusCode: 400);
    }

    try {
      final department = await service.createDepartment(
        name: name,
        localization: localization,
      );

      return jsonResponse(
        {'data': department.toJson()},
        statusCode: 201,
        headers: {'location': '/api/departments/${department.id}'},
      );
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    } catch (error) {
      return _handleError(error);
    }
  });


  router.put('/api/departments/<id>', (Request request, String id) async {
    final departmentId = int.tryParse(id);

    if (departmentId == null) {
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
    final localization = body['localization'];

    if (name is! String || localization is! String) {
      return jsonResponse({
        'error': 'Los campos name, localization, dept_id son obligatorios.',
      }, statusCode: 400);
    }

    try {
      final department = await service.updateDepartment(
        id: departmentId,
        name: name,
        localization: localization,
      );

      if (department == null) {
        return jsonResponse({
          'error': 'Departamento no encontrado.',
        }, statusCode: 404);
      }

      return jsonResponse({'data': department.toJson()});
    } on ArgumentError catch (error) {
      return jsonResponse({'error': error.message.toString()}, statusCode: 400);
    } catch (error) {
      return _handleError(error);
    }
  });
  
}

Response _handleError(Object error) {
  stderr.writeln('Error en DepartmentsRepository/DepartmentsService: $error');

  if (error is ServerException && error.code == '23505') {
    return jsonResponse({
      'error': 'Ya existe el departamento.',
    }, statusCode: 409);
  }

  // Error interno.
  return jsonResponse({
    'error': 'Error interno del servidor.',
  }, statusCode: 500);
}
