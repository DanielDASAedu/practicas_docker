import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/departments_service.dart';
import '../utils/json_response.dart';

void registerDepartmentRoutes(
  Router router,
  DepartmentsService service,
) {

  router.get('/api/departments', (Request request) async {

    final departments = await service.getAllDepartments();

    return jsonResponse({
      'total': departments.length,
      'data': departments.map((department) => department.toJson()).toList(),
    });
  });

  router.get('/api/departments/<id>', (
    Request request,
    String id,
  ) async {

    final departmentId = int.tryParse(id);

    if (departmentId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    final department = await service.getDepartmentById(departmentId);

    if (department == null) {
      return jsonResponse(
        {'error': 'Departamento no encontrado.'},
        statusCode: 404,
      );
    }

    return jsonResponse({
      'data': department.toJson(),
    });
  });

  router.post('/api/departments', (Request request) async {

    final contentType =
        request.headers['content-type'] ?? '';

    if (!contentType.toLowerCase().contains('application/json')) {
      return jsonResponse(
        {'error': 'Se requiere Content-Type application/json.'},
        statusCode: 415,
      );
    }

    dynamic decoded;

    try {
      decoded = jsonDecode(await request.readAsString());
    } on FormatException {
      return jsonResponse(
        {'error': 'El cuerpo de la petición no contiene JSON válido.'},
        statusCode: 400,
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return jsonResponse(
        {'error': 'Se esperaba un objeto JSON.'},
        statusCode: 400,
      );
    }

    final name = decoded['name'];
    final localization = decoded['localization'];

    if (name is! String || localization is! String) {
      return jsonResponse(
        {'error': 'Los campos name y localization son obligatorios.'},
        statusCode: 400,
      );
    }

    try {
      final department = await service.createDepartment(
        name: name,
        localization: localization,
      );

      return jsonResponse(
        {'data': department.toJson()},
        statusCode: 201,
        headers: {
          'location': '/api/departments/${department.id}',
        },
      );

    } on ArgumentError catch (error) {

      return jsonResponse(
        {'error': error.message.toString()},
        statusCode: 400,
      );
    }
  });
}