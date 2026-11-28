/// Model data User untuk endpoint /users dan penyimpanan lokal users_1104.json.
class User {
  final int id;
  final String name;
  final String email;
  final String city;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.city,
  });

  /// Mendukung format address.city dari JSONPlaceholder maupun city datar dari file lokal.
  factory User.fromJson(Map<String, dynamic> json) => User(
        id: json['id'] is int
            ? json['id'] as int
            : int.tryParse(json['id']?.toString() ?? '') ?? 0,
        name: json['name']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        city: json['city']?.toString() ??
            (json['address'] is Map
                ? json['address']['city']?.toString()
                : null) ??
            '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'city': city,
      };

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? city,
  }) =>
      User(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        city: city ?? this.city,
      );
}
