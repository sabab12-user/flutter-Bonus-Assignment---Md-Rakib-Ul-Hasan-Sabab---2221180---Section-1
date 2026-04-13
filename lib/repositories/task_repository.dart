import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskRepository {
  final CollectionReference _tasksCollection = 
      FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(String title, String description) async {
    try {
      final newTask = Task(
        id: '',
        title: title,
        description: description,
        createdAt: DateTime.now(),  // DateTime.now() is fine
      );
      
      await _tasksCollection.add(newTask.toMap());
      print('Task added successfully');
    } catch (e) {
      print('Error adding task: $e');
      throw Exception('Failed to add task');
    }
  }

  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksCollection.doc(taskId).delete();
      print('Task deleted successfully');
    } catch (e) {
      print('Error deleting task: $e');
      throw Exception('Failed to delete task');
    }
  }

  Stream<List<Task>> getTasks() {
    return _tasksCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Task.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }
}