// ApiConfig: valores de ejemplo para futuras integraciones REST/GraphQL.
// Actualmente el proyecto usa un servicio en memoria (`project_service.dart`).
class ApiConfig {
  // Cambia estas URLs si luego conectas un backend local o remoto.
  static const String restBase = 'http://localhost:4000/api';
  static const String graphql = 'http://localhost:4000/graphql';
}
