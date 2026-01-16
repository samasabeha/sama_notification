import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  // ✅ Singleton
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  /// 🔹 Initialize notifications
  Future<void> initialize() async {
    if (_initialized) return;

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings();
    const settings = InitializationSettings(android: androidInit, iOS: iosInit);

    await _notifications.initialize(settings);
    await _createChannels();
    _initialized = true;
  }

  /// 🔹 Create native notification channel
  Future<void> _createChannels() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'default_channel',
      'Default Notifications',
      description: 'Default notifications',
      importance: Importance.high, // Changed to high importance
      enableVibration: true,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// 🔹 Native permission request
  Future<bool> showPermissionDialog() async {
    print('🔍 Checking current permission status...');
    final currentStatus = await Permission.notification.status;
    print('📱 Current permission status: ${currentStatus.isGranted}');

    // If already granted, show notification directly
    if (currentStatus.isGranted) {
      print('✅ Permission already granted, showing welcome notification...');
      await showNotification(
        title: 'Welcome sama',
        body: 'Hello : welcom sama to notifications',
      );
      return true;
    }

    print('🔍 Requesting native permission...');
    // Request native permission directly
    final granted = await Permission.notification.request();
    print('📱 Permission result: ${granted.isGranted}');

    if (granted.isGranted) {
      print('✅ Permission granted, showing native notification...');
      // Show native notification
      await showNotification(
        title: 'Welcome 👋',
        body: 'Notifications are enabled successfully!',
      );
      print('✅ Native notification sent');
      return true;
    } else {
      print('❌ Permission denied');
    }
    return false;
  }

  /// 🔹 Show native notification
  Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    await initialize();

    print('📱 Creating Android notification details...');
    final androidDetails = AndroidNotificationDetails(
      'default_channel',
      'Default Notifications',
      channelDescription: 'Native Android notifications',
      importance: Importance.high, // Changed to high importance
      priority: Priority.high, // Changed to high priority
      playSound: true,
      enableVibration: true,
      autoCancel: true,
      ongoing: false,
      visibility: NotificationVisibility.public, // Make sure it's visible
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: true,
      presentBadge: true,
    );

    final details =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      details,
    );
  }
}
