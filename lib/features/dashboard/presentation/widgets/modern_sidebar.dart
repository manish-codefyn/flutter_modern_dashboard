import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ModernSidebar extends StatelessWidget {
  final bool isCollapsed;
  const ModernSidebar({super.key, this.isCollapsed = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isCollapsed ? 70 : 260,
      height: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        border: Border(
          right: BorderSide(
            color: theme.dividerColor,
          ),
        ),
      ),
      child: Column(
        children: [
          // Logo Section
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 8),
            child: Row(
              mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(FontAwesomeIcons.cube, color: Colors.white, size: 20),
                ),
                if (!isCollapsed) ...[
                  const SizedBox(width: 12),
                  const Flexible(
                    child: Text(
                      'MODERN',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: [
                _SidebarItem(icon: FontAwesomeIcons.chartLine, title: 'Dashboard', isActive: true, isCollapsed: isCollapsed),
                _SidebarItem(icon: FontAwesomeIcons.users, title: 'Customers', isCollapsed: isCollapsed),
                _SidebarItem(icon: FontAwesomeIcons.box, title: 'Products', isCollapsed: isCollapsed),
                _SidebarItem(icon: FontAwesomeIcons.fileInvoice, title: 'Invoices', isCollapsed: isCollapsed),
                _SidebarItem(icon: FontAwesomeIcons.gear, title: 'Settings', isCollapsed: isCollapsed),
              ],
            ),
          ),
          
          // User Profile & Version at bottom
          Padding(
            padding: EdgeInsets.all(isCollapsed ? 8.0 : 16.0),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(isCollapsed ? 4 : 12),
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: isCollapsed 
                    ? CircleAvatar(
                        radius: 16,
                        backgroundColor: theme.primaryColor.withOpacity(0.2),
                        child: Icon(Icons.person, color: theme.primaryColor, size: 18),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: theme.primaryColor.withOpacity(0.2),
                            child: Icon(Icons.person, color: theme.primaryColor, size: 20),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Alex Rivera', 
                                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text('Administrator', 
                                  style: TextStyle(color: Colors.grey, fontSize: 11),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.logout, size: 16, color: Colors.grey),
                        ],
                      ),
                ),
                const SizedBox(height: 12),
                if (!isCollapsed)
                  const Text(
                    'v1.0.4',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final bool isCollapsed;

  const _SidebarItem({
    required this.icon,
    required this.title,
    this.isActive = false,
    this.isCollapsed = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isActive ? theme.primaryColor : Colors.grey;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? theme.primaryColor.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: isCollapsed ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Icon(icon, size: 18, color: color),
              if (!isCollapsed) ...[
                const SizedBox(width: 16),
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: isActive ? color : Colors.grey[600],
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
