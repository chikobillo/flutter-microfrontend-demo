import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class DashboardWidget extends StatelessWidget {
  final int activePoliciesCount;
  final int hospitalPartnersCount;
  final int claimsThisYearCount;
  final String totalCoverage;
  final Function(int) onNavigate;

  const DashboardWidget({
    super.key,
    required this.activePoliciesCount,
    required this.hospitalPartnersCount,
    required this.claimsThisYearCount,
    required this.totalCoverage,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Dashboard',
            style: TextStyle(
              fontSize: isMobile ? 24 : 28,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Overview of your insurance services',
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: isMobile ? 24 : 32),

          // Quick Stats - Mobile responsive grid
          _buildStatsGrid(isMobile),
        ],
      ),
    );
  }

  Widget _buildStatsGrid(bool isMobile) {
    final stats = [
      {
        'title': 'Active Policies',
        'value': '$activePoliciesCount',
        'icon': FIcons.fileText,
        'color': const Color(0xFFDC2626),
      },
      {
        'title': 'Hospital Partners',
        'value': '$hospitalPartnersCount',
        'icon': FIcons.hospital,
        'color': const Color(0xFFDC2626),
      },
      {
        'title': 'Claims This Year',
        'value': '$claimsThisYearCount',
        'icon': FIcons.clipboardList,
        'color': const Color(0xFFDC2626),
      },
      {
        'title': 'Total Coverage',
        'value': totalCoverage,
        'icon': FIcons.shield,
        'color': const Color(0xFFDC2626),
      },
    ];

    if (isMobile) {
      // Mobile: Single column (4 rows)
      return Column(
        children: stats.map((stat) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildStatCard(
            title: stat['title'] as String,
            value: stat['value'] as String,
            icon: stat['icon'] as IconData,
            color: stat['color'] as Color,
          ),
        )).toList(),
      );
    } else {
      // Desktop: horizontal row
      return Row(
        children: stats.map((stat) => Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _buildStatCard(
              title: stat['title'] as String,
              value: stat['value'] as String,
              icon: stat['icon'] as IconData,
              color: stat['color'] as Color,
            ),
          ),
        )).toList(),
      );
    }
  }


  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 200;

        return Container(
          padding: EdgeInsets.all(isMobile ? 12 : 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0F000000),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(isMobile ? 6 : 8),
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(icon, color: Colors.white, size: isMobile ? 16 : 20),
                  ),
                  const Spacer(),
                  FittedBox(
                    child: Text(
                      value,
                      style: TextStyle(
                        fontSize: isMobile ? 18 : 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: isMobile ? 8 : 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: isMobile ? 12 : 14,
                  color: const Color(0xFF64748B),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

}
