class Task {
  final int id;
  String title;
  String description;
  DateTime? dueDate;
  int? assigneeId; // member id
  bool done;

  Task({required this.id, required this.title, this.description = '', this.dueDate, this.assigneeId, this.done = false});

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'] ?? '',
      dueDate: json['dueDate'] != null ? DateTime.parse(json['dueDate']) : null,
      assigneeId: json['assigneeId'],
      done: json['done'] ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'dueDate': dueDate?.toIso8601String(),
        'assigneeId': assigneeId,
        'done': done,
      };
}
