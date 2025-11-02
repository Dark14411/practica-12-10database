import '../../domain/entities/task.dart';

class TaskModel {
  const TaskModel({
    this.id,
    required this.title,
    required this.description,
    this.completed = false,
    this.createdAt,
    this.updatedAt,
  });

  final String? id;
  final String title;
  final String description;
  final bool completed;
  final String? createdAt;
  final String? updatedAt;

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? completed,
    String? createdAt,
    String? updatedAt,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      completed: completed ?? this.completed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      completed: json['completed'] as bool? ?? false,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'title': title,
      'description': description,
      'completed': completed,
    };

    if (id != null) data['id'] = id;

    return data;
  }

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      completed: completed,
    );
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      completed: task.completed,
      createdAt: null, // Will be set by Supabase
      updatedAt: null, // Will be set by Supabase
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskModel &&
        other.id == id &&
        other.title == title &&
        other.description == description &&
        other.completed == completed &&
        other.createdAt == createdAt &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        title.hashCode ^
        description.hashCode ^
        completed.hashCode ^
        createdAt.hashCode ^
        updatedAt.hashCode;
  }

  @override
  String toString() {
    return 'TaskModel(id: \, title: \, description: \, completed: \, createdAt: \, updatedAt: \)';
  }
}
