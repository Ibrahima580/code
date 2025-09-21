class UserProfile {
  final int? id;
  final String username; // Changed from name to username for anonymous identification
  final String country;
  final String language;
  final String? avatarPath;
  final String? deviceId; // Added device ID for anonymous tracking
  final bool isAnonymous; // Added flag to indicate anonymous user
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserProfile({
    this.id,
    required this.username,
    required this.country,
    required this.language,
    this.avatarPath,
    this.deviceId,
    this.isAnonymous = true, // Default to anonymous user
    this.createdAt,
    this.updatedAt,
  });

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'],
      username: map['username'],
      country: map['country'],
      language: map['language'] ?? 'en',
      avatarPath: map['avatar_path'],
      deviceId: map['device_id'],
      isAnonymous: map['is_anonymous'] == 1,
      createdAt: map['created_at'] != null 
          ? DateTime.parse(map['created_at']) 
          : null,
      updatedAt: map['updated_at'] != null 
          ? DateTime.parse(map['updated_at']) 
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'username': username,
      'country': country,
      'language': language,
      'avatar_path': avatarPath,
      'device_id': deviceId,
      'is_anonymous': isAnonymous ? 1 : 0,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  UserProfile copyWith({
    int? id,
    String? username,
    String? country,
    String? language,
    String? avatarPath,
    String? deviceId,
    bool? isAnonymous,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      username: username ?? this.username,
      country: country ?? this.country,
      language: language ?? this.language,
      avatarPath: avatarPath ?? this.avatarPath,
      deviceId: deviceId ?? this.deviceId,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static String generateAnonymousUsername() {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final randomSuffix = (timestamp % 10000).toString().padLeft(4, '0');
    return 'Invité_$randomSuffix';
  }
}
