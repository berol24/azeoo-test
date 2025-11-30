class UserProfile {
  final String firstName;
  final String lastName;
  final String avatarUrl;

  UserProfile({
    required this.firstName,
    required this.lastName,
    required this.avatarUrl,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      avatarUrl: json['avatar'] ?? '',
    );
  }
}
