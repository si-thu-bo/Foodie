class User {
  final String id;
  final String name;
  final String email;
  final String phone;
  final List<Role>? roles;
  final DateTime created;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.roles,
    required this.created,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      roles: json['roles'] == null ? null :  (json['roles']as List).map((r) => Role.fromJson(r)).toList(),
      created: DateTime.parse(json['created']),
    );
  }
}

class Role {
  final String id;
  final String name;
  final List<String> permits;

  Role({required this.id, required this.name, required this.permits});

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['_id'],
      name: json['name'],
      permits: json['permits'].cast<String>(),
    );
  }
}
