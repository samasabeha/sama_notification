class AppConstants {
  // ================= API =================
  static const String apiBaseUrl = 'https://dummyjson.com';

  // Timeouts (seconds)
  static const int apiConnectTimeout = 10;
  static const int apiReceiveTimeout = 10;

  // ---------- Auth ----------
  static const String loginEndpoint = '/auth/login';

  // ---------- Todos (DummyJSON) ----------
  static const String todosEndpoint = '/todos';
  static const String addTodoEndpoint = '/todos/add';
  static const String updateTodoEndpoint = '/todos'; // + /{id}
  static const String deleteTodoEndpoint = '/todos'; // + /{id}
  static const String userTodosEndpoint = '/todos/user'; // + /{userId}

  // ================= Hive Boxes =================
  static const String boxTasks = 'tasks';
  static const String boxCategories = 'categories';
  static const String boxSettings = 'settings';

  // ================= Hive Keys =================
  static const String keyToken = 'accessToken';
  static const String keyUser = 'user_data';
  static const String keyIsDark = 'isDark';
  static const String keyLanguage = 'language';

  // ================= Demo =================
  static const String demoUsername = 'emilys';
  static const String demoPassword = 'emilyspass';
}
