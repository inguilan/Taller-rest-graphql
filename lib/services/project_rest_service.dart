import 'dart:math';

import '../models/project.dart';

class ProjectRestService {
  final Random _rng = Random();

  /// Simula una llamada REST que devuelve una lista de proyectos.
  /// Cada llamada puede variar ligeramente el nombre/fecha para simular cambios en el servidor.
  Future<List<Project>> fetchAll() async {
    await Future.delayed(const Duration(milliseconds: 400));
    final now = DateTime.now();
    final int n = 3 + _rng.nextInt(3);
    return List.generate(n, (i) {
      final id = i + 1;
      return Project(
        id: id,
        name: 'Proyecto REST #$id ${now.second}',
        description:
            'Descripción generada desde el servicio REST (seed ${now.millisecondsSinceEpoch % 1000}).',
        dueDate: now.add(Duration(days: 7 + _rng.nextInt(30))),
        tasks: [],
        members: [],
      );
    });
  }
}
