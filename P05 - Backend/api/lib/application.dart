import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'repositories/users_repository.dart';
import 'repositories/employees_repository.dart';
import 'repositories/departments_repository.dart';

import 'services/users_service.dart';
import 'services/employees_service.dart';
import 'services/departments_service.dart';


import 'routes/health_routes.dart';
import 'routes/user_routes.dart';
import 'routes/employee_routes.dart';
import 'routes/department_routes.dart';

import 'utils/json_response.dart';

Handler createHandler() {

  // Configuración del router.
  final router = Router(
    notFoundHandler: (Request request) {
      return jsonResponse(
        {
          'error': 'Ruta no encontrada.',
          'path': '/${request.url.path}',
        },
        statusCode: 404,
      );
    },
  );

  // Inicializar las dependencias.
  final usersRepository = UsersRepository();
  final usersService = UsersService(usersRepository);

  final departmentsRepository = DepartmentsRepository();
  final departmentsService = DepartmentsService(departmentsRepository);

  final employeesRepository = EmployeesRepository();
  final employeesService = EmployeesService(employeesRepository, departmentsService);

  // Registrar las rutas.
  registerHealthRoutes(router);
  registerUserRoutes(router, usersService);
  registerDepartmentRoutes(router, departmentsService);
  registerEmployeeRoutes(router, employeesService);


  // Construir la aplicación Shelf.
  return const Pipeline()
      .addMiddleware(logRequests())
      .addHandler(router.call);
}