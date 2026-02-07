import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/theme_provider.dart';

class ModernHeader extends ConsumerWidget {
  final bool isMobile;
  final VoidCallback onMenuPressed;
  final VoidCallback onToggleSidebar;

  const ModernHeader({
    super.key,
    required this.isMobile,
    required this.onMenuPressed,
    required this.onToggleSidebar,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        border: Border(
          bottom: BorderSide(
            color: theme.dividerColor,
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(isMobile ? Icons.menu : Icons.menu_open),
            onPressed: isMobile ? onMenuPressed : onToggleSidebar,
          ),
          
          const SizedBox(width: 8),
          if (!isMobile)
            const Text(
              'Overview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          
          const Spacer(),
          
          // Search
          if (!isMobile)
            Flexible(
              child: Container(
                constraints: const BoxConstraints(maxWidth: 300),
                height: 40,
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    prefixIcon: Icon(Icons.search, size: 20),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.only(top: 8),
                  ),
                ),
              ),
            ),
          
          const SizedBox(width: 8),
          
          // Theme Toggle
          IconButton(
            icon: Icon(isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined),
            onPressed: () {
              ref.read(themeModeProvider.notifier).state = 
                isDark ? ThemeMode.light : ThemeMode.dark;
            },
            tooltip: 'Toggle Theme',
          ),
          
          // Notification Dropdown
          _NotificationDropdown(theme: theme),
          
          const SizedBox(width: 16),
          if (!isMobile) const VerticalDivider(indent: 20, endIndent: 20),
          const SizedBox(width: 16),
          
          // Profile Dropdown
          _ProfileDropdown(theme: theme, isMobile: isMobile),
        ],
      ),
    );
  }
}

class _NotificationDropdown extends StatelessWidget {
  final ThemeData theme;
  const _NotificationDropdown({required this.theme});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      icon: Stack(
        children: [
          const Icon(Icons.notifications_none_outlined, color: Colors.grey),
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
              child: const Text('3', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) => [
        const PopupMenuItem(
          enabled: false,
          child: Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
        ),
        const PopupMenuDivider(),
        _buildNotificationItem('New order received', '2 mins ago', Icons.shopping_bag_outlined, Colors.blue),
        _buildNotificationItem('Server maintenance at 12 PM', '1 hr ago', Icons.settings_outlined, Colors.orange),
        _buildNotificationItem('New customer registered', '3 hrs ago', Icons.person_add_outlined, Colors.green),
        const PopupMenuDivider(),
        PopupMenuItem(
          child: Center(child: Text('View All', style: TextStyle(color: theme.primaryColor, fontSize: 12))),
        ),
      ],
    );
  }

  PopupMenuItem<int> _buildNotificationItem(String title, String time, IconData icon, Color color) {
    return PopupMenuItem(
      child: Row(
        children: [
          CircleAvatar(radius: 12, backgroundColor: color.withOpacity(0.1), child: Icon(icon, size: 12, color: color)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12)),
              Text(time, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileDropdown extends StatelessWidget {
  final ThemeData theme;
  final bool isMobile;
  const _ProfileDropdown({required this.theme, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<int>(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isMobile) ...[
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('Alex Rivera', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                Text('Admin', style: TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
            const SizedBox(width: 12),
          ],
          CircleAvatar(
            radius: 18,
            backgroundColor: theme.primaryColor.withOpacity(0.1),
            child: Icon(Icons.person, color: theme.primaryColor, size: 20),
          ),
          const Icon(Icons.arrow_drop_down, color: Colors.grey),
        ],
      ),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder: (context) => [
        const PopupMenuItem(
          child: Row(
            children: [
              Icon(Icons.person_outline, size: 18),
              SizedBox(width: 12),
              Text('My Profile'),
            ],
          ),
        ),
        const PopupMenuItem(
          child: Row(
            children: [
              Icon(Icons.settings_outlined, size: 18),
              SizedBox(width: 12),
              Text('Account Settings'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem(
          child: Row(
            children: [
              Icon(Icons.logout, size: 18, color: Colors.red),
              SizedBox(width: 12),
              Text('Logout', style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ],
    );
  }
}
