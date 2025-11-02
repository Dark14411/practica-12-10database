  qimport '../../../../core/network/dio_client.dart';
import '../models/task_model.dart';

class TasksRemoteDataSource {
  final DioClient _dioClient;

  TasksRemoteDataSource(this._dioClient);

  Future<TaskModel> createTask(TaskModel task) async {
    final response = await _dioClient.post(
      '/rest/v1/tasks?select=*',
      data: {
        'title': task.title,
        'description': task.description,
        'completed': task.completed,
      },
    );

    // Supabase returns an array for INSERT operations
    if (response.data is List) {
      final list = response.data as List;
      if (list.isEmpty) {
        throw Exception('Failed to create task');
      }
      return TaskModel.fromJson(Map<String, dynamic>.from(list.first as Map));
    } else if (response.data is Map) {
      // In case Supabase returns a single object
      return TaskModel.fromJson(
          Map<String, dynamic>.from(response.data as Map));
    } else {
      throw Exception('Unexpected response format from Supabase');
    }
  }

  Future<TaskModel> getTaskDetails(String taskId) async {
    final response =
        await _dioClient.get('/rest/v1/tasks?id=eq.$taskId&select=*');
    final list = response.data as List;
    if (list.isEmpty) {
      throw Exception('Task not found');
    }
    return TaskModel.fromJson(Map<String, dynamic>.from(list.first as Map));
  }

  Future<List<TaskModel>> getAllTasks({
    int page = 1,
    int limit = 10,
  }) async {
    final response = await _dioClient.get(
      '/rest/v1/tasks',
      queryParams: {
        'select': '*',
        'order': 'created_at.desc',
      },
    );
    final list = response.data as List;
    return list
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<List<TaskModel>> searchTasks(String query) async {
    final response = await _dioClient.get(
      '/rest/v1/tasks',
      queryParams: {
        'or': '(title.ilike.*$query*,description.ilike.*$query*)',
        'select': '*',
        'order': 'created_at.desc',
      },
    );
    final list = response.data as List;
    return list
        .map((e) => TaskModel.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  Future<void> deleteTask(String taskId) async {
    await _dioClient.delete('/rest/v1/tasks?id=eq.$taskId');
  }

  Future<TaskModel> updateTask(TaskModel task) async {
    final response = await _dioClient.patch(
      '/rest/v1/tasks?id=eq.${task.id}&select=*',
      data: {
        'title': task.title,
        'description': task.description,
        'completed': task.completed,
        'updated_at': DateTime.now().toIso8601String(),
      },
    );

    // Supabase returns an array for UPDATE operations
    if (response.data is List) {
      final list = response.data as List;
      if (list.isEmpty) {
        throw Exception('Task not found');
      }
      return TaskModel.fromJson(Map<String, dynamic>.from(list.first as Map));
    } else if (response.data is Map) {
      // In case Supabase returns a single object
      return TaskModel.fromJson(
          Map<String, dynamic>.from(response.data as Map));
    } else {
      throw Exception('Unexpected response format from Supabase');
    }
  }
}
