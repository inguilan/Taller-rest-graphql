
Servicios disponibles (caso marketplace y proyectos):

- `project_service.dart` -> servicio in-memory para Proyectos y Tareas (MVP existente)
- `project_rest_service.dart` -> servicio REST simulado (ejemplos de datos dinámicos)
- `project_graphql_service.dart` -> servicio GraphQL simulado (fetch random project)
- `provider_service.dart` -> servicio simulado para el Marketplace (lista y detalle)

Nota: Todas las integraciones REST/GraphQL en este repo están simuladas localmente (no hay llamadas de red reales). Si deseas reactivar integraciones reales, añade las dependencias necesarias en `pubspec.yaml`.
