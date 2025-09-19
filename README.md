Taller: Demo Flutter - Marketplace + Projects (REST vs GraphQL simulados)

Este repositorio contiene una aplicación Flutter de ejemplo que ilustra dos
casos de uso internos (sin backend real):

- Marketplace: un listado de proveedores (cards), detalle y datos en memoria.
- Projects: un demo de gestión de proyectos y tareas que también muestra dos
	modos conceptuales de consumo de datos —"REST" y "GraphQL"— pero ambos son
	simulaciones locales (sin llamadas HTTP/GraphQL reales).

Objetivo: ofrecer una base educativa y visual para comparar comportamiento de
clientes frente a APIs (REST vs GraphQL) sin depender de servicios externos.

Contenido importante
- `lib/screens/home_screen.dart` — pantalla principal con acceso a los demos.
- `lib/screens/marketplace_list_screen.dart` — listado y detalle de proveedores.
- `lib/screens/project_list_screen.dart` — demo Projects con modo `REST` y
	modo `GraphQL` (ambos simulados).
- `lib/services/` — servicios simulados que alimentan las pantallas:
	- `project_service.dart` — CRUD en memoria para Projects y Tasks.
	- `project_rest_service.dart` — simulación de un endpoint REST con datos
		dinámicos.
	- `project_graphql_service.dart` — simulación de un servidor GraphQL que
		devuelve un proyecto aleatorio.
	- `provider_service.dart` — lista y detalle de proveedores para Marketplace.

Nota sobre integraciones reales
Todas las llamadas a REST o GraphQL en este repositorio son simuladas y no
requieren ni realizan tráfico de red. Si deseas activar integraciones reales,
añade las dependencias necesarias en `pubspec.yaml` (por ejemplo `http` o
`graphql_flutter`) y reemplaza los servicios simulados por clientes reales.

Requisitos
- Flutter SDK compatible con Dart SDK >= 3.9 (ver `pubspec.yaml`).

Cómo ejecutar (local)
1. Abre una terminal en la carpeta del proyecto (ej: Windows cmd.exe):

```bash
cd c:\Users\dell\Desktop\Flutter_1\REST-TALLER\flutter_application_1
flutter pub get
flutter run
```

2. La app se ejecuta en el emulador/ dispositivo conectado. En `Home` elige
	 "Marketplace" o "Projects (REST/GraphQL)" para explorar las demos.

Notas de desarrollo
- El proyecto está pensado como ejemplo educativo y de demostración. Puedes
	reusar modelos y servicios como base para integrar persistencia (Hive,
	SharedPreferences) o un backend real.
- Si añades dependencias, actualiza `pubspec.yaml` y ejecuta `flutter pub get`.

Licencia y créditos
- Código y material creado para el taller. Revisa el historial de git para
	versiones anteriores y archivos eliminados si necesitas recuperar el caso
	de ganadería original.

¿Siguiente paso?
- Puedo ejecutar el analizador y/o abrir las pantallas para comprobar que
	muestran datos (lo dejo en tu mano). También puedo mejorar el UI del
	Marketplace si quieres.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
