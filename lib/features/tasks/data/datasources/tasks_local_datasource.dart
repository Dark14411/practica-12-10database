import '../../domain/entities/task.dart';

class TasksLocalDataSource {
  final List<Task> _tasks = [];

  // Obtiene todas las tareas guardadas
  Future<List<Task>> getTasks() async {
    // Retorna una copia de la lista
    return List<Task>.from(_tasks);
  }

  // Guarda una lista completa de tareas (sobrescribe lo que había)
  Future<void> saveTasks(List<Task> tasks) async {
    _tasks.clear();
    _tasks.addAll(tasks);
  }

  // Añade o actualiza una sola tarea
  Future<void> saveTask(Task task) async {
    // Busca si la tarea ya existe
    final existingIndex = _tasks.indexWhere((t) => t.id == task.id);
    if (existingIndex >= 0) {
      _tasks[existingIndex] = task;
    } else {
      _tasks.add(task);
    }
  }

  // Elimina una tarea
  Future<void> deleteTask(String taskId) async {
    _tasks.removeWhere((task) => task.id == taskId);
  }

  Future<void> clearCache() async {
    _tasks.clear();
  }
}
