import 'package:flutter/material.dart';
import '../../../../core/widgets/responsive_layout.dart';
import '../widgets/modern_sidebar.dart';
import '../widgets/modern_header.dart';
import 'overview_view.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isSidebarCollapsed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const ModernSidebar(), // For Mobile
      body: ResponsiveLayout(
        mobile: _buildBody(context, true),
        desktop: Row(
          children: [
            ModernSidebar(isCollapsed: _isSidebarCollapsed),
            Expanded(
              child: _buildBody(context, false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, bool isMobile) {
    return Column(
      children: [
        ModernHeader(
          isMobile: isMobile,
          onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
          onToggleSidebar: () => setState(() => _isSidebarCollapsed = !_isSidebarCollapsed),
        ),
        const Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: OverviewView(),
          ),
        ),
      ],
    );
  }
}
