class UserModel {
  final int id;
  final String name;
  final String username;
  final RoleModel role;
  final ClassModel classInfo;

  UserModel({
    required this.id,
    required this.name,
    required this.username,
    required this.role,
    required this.classInfo,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      username: json['username'],
      role: RoleModel.fromJson(json['role']),
      classInfo: ClassModel.fromJson(json['class']),
    );
  }
}

class RoleModel {
  final int id;
  final String name;

  RoleModel({required this.id, required this.name});

  factory RoleModel.fromJson(Map<String, dynamic> json) {
    return RoleModel(id: json['id'], name: json['name']);
  }
}

class ClassModel {
  final int id;
  final String name;

  ClassModel({required this.id, required this.name});

  factory ClassModel.fromJson(Map<String, dynamic> json) {
    return ClassModel(id: json['id'], name: json['name']);
  }
}

class AuthResponseModel {
  final bool success;
  final String message;
  final String token;
  final UserModel user;

  AuthResponseModel({
    required this.success,
    required this.message,
    required this.token,
    required this.user,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      success: json['success'],
      message: json['message'],
      token: json['data']['token'],
      user: UserModel.fromJson(json['data']['user']),
    );
  }
}
