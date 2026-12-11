import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/employees_service.dart';
import '../utils/json_response.dart';

void registerEmployeeRoutes(
  Router router,
  EmployeesService service,
) {

  router.get('/api/employees', (Request request) async {

    final employees = await service.getAllEmployees();

    return jsonResponse({
      'total': employees.length,
      'data': employees.map((employee) => employee.toJson()).toList(),
    });
  });

  router.get('/api/employees/<id>', (
    Request request,
    String id,
  ) async {

    final employeeId = int.tryParse(id);

    if (employeeId == null) {
      return jsonResponse(
        {'error': 'El identificador no es válido.'},
        statusCode: 400,
      );
    }

    final employee = await service.getEmployeeById(employeeId);

    if (employee == null) {
      return jsonResponse(
        {'error': 'Empleado no encontrado.'},
        statusCode: 404,
      );
    }

    return jsonResponse({
      'data': employee.toJson(),
    });
  });

  router.post('/api/employees', (Request request) async {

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
    final job = decoded['job'];
    final deptId = int.tryParse(decoded['deptId'].toString());

    if (name is! String || job is! String || deptId == null) {
      return jsonResponse(
        {'error': 'Los campos name, job, deptId son obligatorios.'},
        statusCode: 400,
      );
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
        headers: {
          'location': '/api/employees/${employee.id}',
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