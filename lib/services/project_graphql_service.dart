import 'dart:math';

import '../models/project.dart';
import '../models/task.dart';

class ProjectGraphqlService {
  final Random _rng = Random();

  /// Simula una consulta GraphQL que devuelve el detalle de un proyecto al azar.
  Future<Project> fetchRandomProject() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final id = 100 + _rng.nextInt(900);
    final now = DateTime.now();
    return Project(
      id: id,
      name: 'Proyecto GraphQL #$id',
      description: 'Detalle cargado vía GraphQL (simulado).',
      dueDate: now.add(Duration(days: 10 + _rng.nextInt(50))),
      tasks: List.generate(
        3,
        (i) => Task(
          id: i + 1,
          title: 'Tarea ${i + 1}',
          description: 'Tarea generada',
          dueDate: now.add(Duration(days: i + 1)),
          assigneeId: null,
          done: _rng.nextBool(),
        ),
      ),
      members: [],
    );
  }
}
