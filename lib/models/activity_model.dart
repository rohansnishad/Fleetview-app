import 'package:flutter/material.dart';

/// Category tag used for filtering and visual badging in activity feeds.
enum ActivityCategory {
  all('All'),
  users('Users'),
  tasks('Tasks'),
  system('System');

  const ActivityCategory(this.label);
  final String label;
}

/// Model representing a recent activity item shown on the dashboard and activity tab.
class ActivityModel {
  const ActivityModel({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.icon,
    required this.accentColor,
    required this.badgeBackground,
    required this.category,
    this.statusLabel = 'Completed',
  });

  final String id;
  final String title;
  final String description;
  final String dateTime;
  final IconData icon;
  final Color accentColor;
  final Color badgeBackground;
  final ActivityCategory category;
  final String statusLabel;
}

/// Model representing a summary metric card on the home dashboard.
class DashboardMetric {
  const DashboardMetric({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.badgeBackground,
  });

  final String title;
  final int value;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Color badgeBackground;
}

/// Model representing an in-app notification item.
class NotificationItem {
  const NotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.icon,
    required this.isUnread,
  });

  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final IconData icon;
  final bool isUnread;
}
