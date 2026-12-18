import 'package:backend_docker_api/routes/department_routes.dart';
import 'package:backend_docker_api/routes/employee_routes.dart';
import 'package:backend_docker_api/services/departments_service.dart';
import 'package:backend_docker_api/services/employees_service.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import 'routes/health_routes.dart';
import 'routes/user_routes.dart';

import 'services/users_service.dart';

Handler createHandler({
  required UsersService usersService,
  required DepartmentsService departmentsService,
  required EmployeesService employeesService,
}) {
  // Crear el router.
  final router = Router(
    notFoundHandler: (Request request) {
      return Response(404, body: 'Ruta no encontrada: /${request.url.path}');
    },
  );

  // Registrar las rutas.
  registerHealthRoutes(router);

  registerUserRoutes(router, usersService);

  registerEmployeeRoutes(router, employeesService);

  registerDepartmentRoutes(router, departmentsService);

  // Construir la aplicación Shelf.
  return const Pipeline().addMiddleware(logRequests()).addHandler(router.call);
}
