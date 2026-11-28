/// Model data Admin dengan fallback department ke company.name dari JSONPlaceholder.
class Admin {
  final int id;
  final String name;
  final String email;
  final String department;

  const Admin({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
  });

  factory Admin.fromJson(Map<String, dynamic> json) => Admin(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '') ?? 0,
        name: json['name']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        department: json['department']?.toString() ??
            (json['company'] is Map
                ? json['company']['name']?.toString()
                : null) ??
            'General',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'department': department,
      };

  Admin copyWith({
    int? id,
    String? name,
    String? email,
    String? department,
  }) =>
      Admin(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        department: department ?? this.department,
      );
}
