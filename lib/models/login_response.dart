class LoginResponse {
  final String token;
  final String expiration;
  final int userId;
  final String name;
  final List<String> roles;
  final String refreshToken;
  final String refreshTokenExpiry;

  LoginResponse({
    required this.token,
    required this.expiration,
    required this.userId,
    required this.name,
    required this.roles,
    required this.refreshToken,
    required this.refreshTokenExpiry,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json["token"] ?? "",
      expiration: json["expiration"] ?? "",
      userId: json["userId"] ?? 0,
      name: json["name"] ?? "",
      roles: List<String>.from(json["roles"] ?? []),
      refreshToken: json["refreshToken"] ?? "",
      refreshTokenExpiry: json["refreshTokenExpiry"] ?? "",
    );
  }
}
