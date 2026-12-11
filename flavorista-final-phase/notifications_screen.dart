import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/notification_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/reusable_widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifProv = context.watch<NotificationProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: notifProv.markAllAsRead,
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: notifProv.notifications.isEmpty
          ? const EmptyStateWidget(
              icon: Icons.notifications_off_outlined,
              title: 'No notifications',
              subtitle: 'Order confirmations and discount alerts will appear here.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifProv.notifications.length,
              itemBuilder: (context, index) {
                final item = notifProv.notifications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      Icons.notifications_active_outlined,
                      color: item.isRead ? Colors.grey : AppTheme.primaryCoral,
                    ),
                    title: Text(
                      item.title,
                      style: TextStyle(
                        fontWeight: item.isRead ? FontWeight.w600 : FontWeight.w800,
                      ),
                    ),
                    subtitle: Text('${item.message}\n${item.timeLabel}'),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
