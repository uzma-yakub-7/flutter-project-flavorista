import 'package:flutter/material.dart';
import '../models/models.dart';
import '../services/mock_data_service.dart';

class NotificationProvider extends ChangeNotifier {
  final List<AppNotification> _notifications = [];

  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void loadNotifications() {
    if (_notifications.isEmpty) {
      _notifications.addAll(MockDataService.getInitialNotifications());
      notifyListeners();
    }
  }

  void addNotification(String title, String message) {
    _notifications.insert(
      0,
      AppNotification(
        id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        message: message,
        timeLabel: 'Just now',
        isRead: false,
      ),
    );
    notifyListeners();
  }

  void markAllAsRead() {
    for (final n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }
}
