enum UserRole { seeker, employer }

class UserModel {
  final String id;
  final String email;
  final String name;
  final UserRole role;

  const UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'].toString(),
      email: json['email'] as String,
      name: json['name'] as String,
      role: (json['role'] as String).toLowerCase() == 'employer'
          ? UserRole.employer
          : UserRole.seeker,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'role': role.name,
      };
}
