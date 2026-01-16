import 'package:get/get.dart';
import '../models/todo_model.dart';
import '../services/api/todo_api_service.dart';
import '../services/api/todo_hive_service.dart';

class TodoController extends GetxController {
  final TodoApiService apiService = TodoApiService();
  final TodoHiveService hiveService = TodoHiveService();

  var todos = <TodoModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTodos();
  }

  Future<void> loadTodos() async {
    isLoading.value = true;

    try {
      final cached = await hiveService.getTodos();
      if (cached.isNotEmpty) {
        todos.assignAll(cached);
      }

      final remote = await apiService.fetchTodos();

      // تحويل Todo إلى TodoModel قبل الحفظ
      final remoteModels = remote.map((t) => TodoModel(
        id: t.id,
        title: t.title,
        completed: t.completed,
      )).toList();

      todos.assignAll(remoteModels);
      await hiveService.saveTodos(remoteModels);
    } finally {
      isLoading.value = false;
    }
  }
}
