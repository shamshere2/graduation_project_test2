import '../../domain/entities/auth_response.dart';

class AuthResponseModel extends AuthResponse {
  AuthResponseModel({required super.token, super.role = 'parent'});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    final token =
        json['token'] ?? json['accessToken'] ?? json['data']?['token'];
    if (token == null || token is! String || token.isEmpty) {
      throw Exception('Failed to parse authentication token.');
    }
    final role = json['role'] ?? json['data']?['role'] ?? 'parent';
    return AuthResponseModel(token: token, role: role);
  }
}
