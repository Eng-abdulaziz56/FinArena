import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? avatar;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final UserLevel level;
  final int experiencePoints;
  final int totalLessonsCompleted;
  final int totalQuizzesPassed;
  final List<String> achievements;
  final Map<String, dynamic> preferences;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.avatar,
    required this.createdAt,
    required this.lastLoginAt,
    this.level = UserLevel.beginner,
    this.experiencePoints = 0,
    this.totalLessonsCompleted = 0,
    this.totalQuizzesPassed = 0,
    this.achievements = const [],
    this.preferences = const {},
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? avatar,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    UserLevel? level,
    int? experiencePoints,
    int? totalLessonsCompleted,
    int? totalQuizzesPassed,
    List<String>? achievements,
    Map<String, dynamic>? preferences,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      level: level ?? this.level,
      experiencePoints: experiencePoints ?? this.experiencePoints,
      totalLessonsCompleted: totalLessonsCompleted ?? this.totalLessonsCompleted,
      totalQuizzesPassed: totalQuizzesPassed ?? this.totalQuizzesPassed,
      achievements: achievements ?? this.achievements,
      preferences: preferences ?? this.preferences,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'avatar': avatar,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
      'level': level.name,
      'experiencePoints': experiencePoints,
      'totalLessonsCompleted': totalLessonsCompleted,
      'totalQuizzesPassed': totalQuizzesPassed,
      'achievements': achievements,
      'preferences': preferences,
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      lastLoginAt: DateTime.parse(json['lastLoginAt'] as String),
      level: UserLevel.values.firstWhere(
        (e) => e.name == json['level'],
        orElse: () => UserLevel.beginner,
      ),
      experiencePoints: json['experiencePoints'] as int? ?? 0,
      totalLessonsCompleted: json['totalLessonsCompleted'] as int? ?? 0,
      totalQuizzesPassed: json['totalQuizzesPassed'] as int? ?? 0,
      achievements: List<String>.from(json['achievements'] as List? ?? []),
      preferences: Map<String, dynamic>.from(json['preferences'] as Map? ?? {}),
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        avatar,
        createdAt,
        lastLoginAt,
        level,
        experiencePoints,
        totalLessonsCompleted,
        totalQuizzesPassed,
        achievements,
        preferences,
      ];
}

enum UserLevel {
  beginner,
  intermediate,
  advanced,
  expert,
}

extension UserLevelExtension on UserLevel {
  String get displayName {
    switch (this) {
      case UserLevel.beginner:
        return 'Beginner';
      case UserLevel.intermediate:
        return 'Intermediate';
      case UserLevel.advanced:
        return 'Advanced';
      case UserLevel.expert:
        return 'Expert';
    }
  }

  int get requiredExperience {
    switch (this) {
      case UserLevel.beginner:
        return 0;
      case UserLevel.intermediate:
        return 100;
      case UserLevel.advanced:
        return 500;
      case UserLevel.expert:
        return 1000;
    }
  }

  String get description {
    switch (this) {
      case UserLevel.beginner:
        return 'Just starting your financial journey';
      case UserLevel.intermediate:
        return 'Building a solid foundation';
      case UserLevel.advanced:
        return 'Mastering complex concepts';
      case UserLevel.expert:
        return 'Financial education guru';
    }
  }
}