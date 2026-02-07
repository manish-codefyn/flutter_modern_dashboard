import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_theme.dart';
import '../widgets/stats_card.dart';
import '../widgets/modern_table.dart';
import '../widgets/modern_form.dart';
import '../widgets/modern_modal_form.dart';
import '../widgets/modern_charts.dart';

class OverviewView extends StatelessWidget {
  const OverviewView({super.key});

  void _showCreateModal(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const ModernModalForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dashboard Overview',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Welcome back, here\'s what\'s happening today.',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
            ElevatedButton.icon(
              onPressed: () => _showCreateModal(context),
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Create New'),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        
        // Stats Grid
        LayoutBuilder(
          builder: (context, constraints) {
            double width = constraints.maxWidth;
            int crossAxisCount = width > 1200 ? 4 : width > 800 ? 2 : 1;
            double childAspectRatio = width > 1400 ? 2.5 : width > 800 ? 2.2 : 3.0;

            return GridView.count(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: childAspectRatio,
              children: const [
                StatsCard(
                  title: 'Total Revenue',
                  value: '\$45,231.89',
                  trend: '+20.1% from last month',
                  icon: FontAwesomeIcons.dollarSign,
                  color: AppTheme.primaryColor,
                  gradient: AppTheme.primaryGradient,
                ),
                StatsCard(
                  title: 'Active Users',
                  value: '2,350',
                  trend: '+180.1% from last month',
                  icon: FontAwesomeIcons.users,
                  color: AppTheme.secondaryColor,
                ),
                StatsCard(
                  title: 'Sales',
                  value: '+12,234',
                  trend: '+19% from last month',
                  icon: FontAwesomeIcons.cartShopping,
                  color: AppTheme.secondaryColor,
                  gradient: AppTheme.successGradient,
                ),
                StatsCard(
                  title: 'Active Now',
                  value: '+573',
                  trend: '+201 since last hour',
                  icon: FontAwesomeIcons.bolt,
                  color: AppTheme.accentColor,
                  gradient: AppTheme.warningGradient,
                ),
              ],
            );
          },
        ),
        
        const SizedBox(height: 32),

        // Charts Section
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 1100) {
              return const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: RevenueLineChart()),
                  SizedBox(width: 24),
                  Expanded(flex: 1, child: SalesDonutChart()),
                ],
              );
            } else {
              return const Column(
                children: [
                  RevenueLineChart(),
                  SizedBox(height: 24),
                  SalesDonutChart(),
                ],
              );
            }
          },
        ),

        const SizedBox(height: 32),
        
        // Table and Form Section
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 900) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    flex: 2,
                    child: ModernTable(),
                  ),
                  const SizedBox(width: 24),
                  const Expanded(
                    flex: 1,
                    child: ModernForm(),
                  ),
                ],
              );
            } else {
              return const Column(
                children: [
                  ModernTable(),
                  SizedBox(height: 24),
                  ModernForm(),
                ],
              );
            }
          },
        ),
      ],
    );
  }
}
