import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category;
  final String content;
  final List<String> tags;
  final int estimatedDuration; // in minutes
  final LessonDifficulty difficulty;
  final int experiencePoints;
  final List<String> prerequisites;
  final List<String> resources;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isPublished;

  const Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.content,
    this.tags = const [],
    this.estimatedDuration = 15,
    this.difficulty = LessonDifficulty.beginner,
    this.experiencePoints = 10,
    this.prerequisites = const [],
    this.resources = const [],
    required this.createdAt,
    required this.updatedAt,
    this.isPublished = true,
  });

  Lesson copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? content,
    List<String>? tags,
    int? estimatedDuration,
    LessonDifficulty? difficulty,
    int? experiencePoints,
    List<String>? prerequisites,
    List<String>? resources,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isPublished,
  }) {
    return Lesson(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      content: content ?? this.content,
      tags: tags ?? this.tags,
      estimatedDuration: estimatedDuration ?? this.estimatedDuration,
      difficulty: difficulty ?? this.difficulty,
      experiencePoints: experiencePoints ?? this.experiencePoints,
      prerequisites: prerequisites ?? this.prerequisites,
      resources: resources ?? this.resources,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isPublished: isPublished ?? this.isPublished,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'content': content,
      'tags': tags,
      'estimatedDuration': estimatedDuration,
      'difficulty': difficulty.name,
      'experiencePoints': experiencePoints,
      'prerequisites': prerequisites,
      'resources': resources,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isPublished': isPublished,
    };
  }

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      content: json['content'] as String,
      tags: List<String>.from(json['tags'] as List? ?? []),
      estimatedDuration: json['estimatedDuration'] as int? ?? 15,
      difficulty: LessonDifficulty.values.firstWhere(
        (e) => e.name == json['difficulty'],
        orElse: () => LessonDifficulty.beginner,
      ),
      experiencePoints: json['experiencePoints'] as int? ?? 10,
      prerequisites: List<String>.from(json['prerequisites'] as List? ?? []),
      resources: List<String>.from(json['resources'] as List? ?? []),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isPublished: json['isPublished'] as bool? ?? true,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        content,
        tags,
        estimatedDuration,
        difficulty,
        experiencePoints,
        prerequisites,
        resources,
        createdAt,
        updatedAt,
        isPublished,
      ];
}

enum LessonDifficulty {
  beginner,
  intermediate,
  advanced,
}

extension LessonDifficultyExtension on LessonDifficulty {
  String get displayName {
    switch (this) {
      case LessonDifficulty.beginner:
        return 'Beginner';
      case LessonDifficulty.intermediate:
        return 'Intermediate';
      case LessonDifficulty.advanced:
        return 'Advanced';
    }
  }

  String get description {
    switch (this) {
      case LessonDifficulty.beginner:
        return 'Basic concepts for newcomers';
      case LessonDifficulty.intermediate:
        return 'Building on foundational knowledge';
      case LessonDifficulty.advanced:
        return 'Complex topics for experienced learners';
    }
  }
}

class LessonProgress extends Equatable {
  final String lessonId;
  final String userId;
  final bool isCompleted;
  final DateTime? completedAt;
  final int timeSpent; // in seconds
  final double progress; // 0.0 to 1.0
  final Map<String, dynamic> quizResults;

  const LessonProgress({
    required this.lessonId,
    required this.userId,
    this.isCompleted = false,
    this.completedAt,
    this.timeSpent = 0,
    this.progress = 0.0,
    this.quizResults = const {},
  });

  LessonProgress copyWith({
    String? lessonId,
    String? userId,
    bool? isCompleted,
    DateTime? completedAt,
    int? timeSpent,
    double? progress,
    Map<String, dynamic>? quizResults,
  }) {
    return LessonProgress(
      lessonId: lessonId ?? this.lessonId,
      userId: userId ?? this.userId,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      timeSpent: timeSpent ?? this.timeSpent,
      progress: progress ?? this.progress,
      quizResults: quizResults ?? this.quizResults,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lessonId': lessonId,
      'userId': userId,
      'isCompleted': isCompleted,
      'completedAt': completedAt?.toIso8601String(),
      'timeSpent': timeSpent,
      'progress': progress,
      'quizResults': quizResults,
    };
  }

  factory LessonProgress.fromJson(Map<String, dynamic> json) {
    return LessonProgress(
      lessonId: json['lessonId'] as String,
      userId: json['userId'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
      timeSpent: json['timeSpent'] as int? ?? 0,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      quizResults: Map<String, dynamic>.from(json['quizResults'] as Map? ?? {}),
    );
  }

  @override
  List<Object?> get props => [
        lessonId,
        userId,
        isCompleted,
        completedAt,
        timeSpent,
        progress,
        quizResults,
      ];
}