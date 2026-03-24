enum UserRole { user, admin }

/// App user profile model.
class AppUser {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  final DateTime joinedDate;
  final int tripsCount;
  final int countriesVisited;
  final UserRole role;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl = '',
    required this.joinedDate,
    this.tripsCount = 0,
    this.countriesVisited = 0,
    this.role = UserRole.user,
  });

  bool get isAdmin => role == UserRole.admin;

  AppUser copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    DateTime? joinedDate,
    int? tripsCount,
    int? countriesVisited,
    UserRole? role,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      joinedDate: joinedDate ?? this.joinedDate,
      tripsCount: tripsCount ?? this.tripsCount,
      countriesVisited: countriesVisited ?? this.countriesVisited,
      role: role ?? this.role,
    );
  }
}
