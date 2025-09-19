import 'dart:async';

import '../models/member.dart';
import '../models/project.dart';
import '../models/task.dart';

class ProjectService {
  final List<Project> _store = [];
  int _nextId = 1;

  Future<List<Project>> list() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return List.from(_store);
  }

  Future<Project> create(
    String name, {
    String description = '',
    DateTime? dueDate,
  }) async {
    final p = Project(
      id: _nextId++,
      name: name,
      description: description,
      dueDate: dueDate,
    );
    _store.add(p);
    await Future.delayed(const Duration(milliseconds: 200));
    return p;
  }

  Future<Project?> getById(int id) async {
    await Future.delayed(const Duration(milliseconds: 150));
    try {
      return _store.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<Project> update(Project project) async {
    final idx = _store.indexWhere((p) => p.id == project.id);
    if (idx == -1) throw Exception('Not found');
    _store[idx] = project;
    await Future.delayed(const Duration(milliseconds: 150));
    return project;
  }

  Future<void> delete(int id) async {
    _store.removeWhere((p) => p.id == id);
    await Future.delayed(const Duration(milliseconds: 100));
  }

  // Task operations
  Future<Task> addTask(int projectId, Task task) async {
    final p = await getById(projectId);
    if (p == null) throw Exception('Project not found');
    final t = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: task.title,
      description: task.description,
      dueDate: task.dueDate,
      assigneeId: task.assigneeId,
      done: task.done,
    );
    p.tasks.add(t);
    await update(p);
    return t;
  }

  Future<void> toggleTaskDone(int projectId, int taskId) async {
    final p = await getById(projectId);
    if (p == null) throw Exception('Project not found');
    final t = p.tasks.firstWhere((t) => t.id == taskId);
    t.done = !t.done;
    await update(p);
  }

  // Member ops
  Future<Member> addMember(int projectId, Member m) async {
    final p = await getById(projectId);
    if (p == null) throw Exception('Project not found');
    final member = Member(
      id: DateTime.now().millisecondsSinceEpoch,
      name: m.name,
      email: m.email,
    );
    p.members.add(member);
    await update(p);
    return member;
  }
}
