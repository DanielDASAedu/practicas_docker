// ===================================
// VALIDACIÓN DEL CUERPO JSON
// ===================================



import 'dart:convert';

import 'package:backend_docker_api/utils/json_response.dart';
import 'package:shelf/shelf.dart';

class JsonBodyResult {
  final Map<String, dynamic>? data;
  final Response? errorResponse;

  const JsonBodyResult.success(this.data)
      : errorResponse = null;

  const JsonBodyResult.failure(this.errorResponse)
      : data = null;
}

Future<JsonBodyResult> readJsonBody(
  Request request,
) async {

  // Comprobar Content-Type.
  final contentType = request.headers['content-type'] ?? '';

  if (!contentType.toLowerCase().contains('application/json')) {
    return JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se requiere Content-Type application/json.'},
        statusCode: 415,
      ),
    );
  }

  // Decodificar JSON.
  dynamic decoded;

  try {
    decoded = jsonDecode(await request.readAsString());

  } on FormatException {
    return JsonBodyResult.failure(
      jsonResponse(
        {'error': 'El cuerpo no contiene JSON válido.'},
        statusCode: 400,
      ),
    );
  }

  // Comprobar que sea un objeto JSON.
  if (decoded is! Map<String, dynamic>) {
    return JsonBodyResult.failure(
      jsonResponse(
        {'error': 'Se esperaba un objeto JSON.'},
        statusCode: 400,
      ),
    );
  }

  return JsonBodyResult.success(decoded);
}
