import 'package:flutter/material.dart';
import 'task_list_screen.dart';
import 'profile_screen.dart';
import '../services/notification_service.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final NotificationService _notificationService = NotificationService();

  final List<Widget> _pages = [
    const TaskListScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Show permission dialog and welcome notification after login
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showPermissionDialog();
      
      // Also test notification directly after 2 seconds
      Future.delayed(const Duration(seconds: 2), () {
        _notificationService.showNotification(
          title: 'Test Notification',
          body: 'This is a test to ensure notifications work!',
        );
      });
    });
  }

  Future<void> _showPermissionDialog() async {
    await _notificationService.showPermissionDialog();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.task_alt),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
