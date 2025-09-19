import 'member.dart';
import 'task.dart';

class Project {
  final int id;
  String name;
  String description;
  DateTime? dueDate;
  List<Task> tasks;
  List<Member> members;

  Project({
    required this.id,
    required this.name,
    this.description = '',
    this.dueDate,
    List<Task>? tasks,
    List<Member>? members,
  }) : tasks = tasks ?? [],
       members = members ?? [];

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      tasks:
          (json['tasks'] as List<dynamic>?)
              ?.map((e) => Task.fromJson(e))
              .toList() ??
          [],
      members:
          (json['members'] as List<dynamic>?)
              ?.map((e) => Member.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'dueDate': dueDate?.toIso8601String(),
    'tasks': tasks.map((t) => t.toJson()).toList(),
    'members': members.map((m) => m.toJson()).toList(),
  };
}
