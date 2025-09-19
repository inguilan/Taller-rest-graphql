class Member {
  final int id;
  String name;
  String email;

  Member({required this.id, required this.name, this.email = ''});

  factory Member.fromJson(Map<String, dynamic> json) => Member(id: json['id'], name: json['name'], email: json['email'] ?? '');

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'email': email};
}
