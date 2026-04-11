class UserProfile {
  final String id;
  final String name;
  final String email;
  final String bio;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.bio,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'bio': bio,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      bio: map['bio'],
    );
  }

  UserProfile copyWith({
    String? id,
    String? name,
    String? email,
    String? bio,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
    );
  }
}
