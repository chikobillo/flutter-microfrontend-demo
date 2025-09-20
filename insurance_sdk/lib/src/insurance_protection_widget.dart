import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:dashboard/dashboard.dart';
import 'package:policy_carousel/policy_carousel.dart';
import 'package:hospital_partners/hospital_partners.dart';
import 'package:claims_form/claims_form.dart';

class InsuranceProtectionWidget extends StatefulWidget {
  final Function(Widget)? onNavigateToDetail;

  const InsuranceProtectionWidget({
    super.key,
    this.onNavigateToDetail,
  });

  @override
  State<InsuranceProtectionWidget> createState() => _InsuranceProtectionWidgetState();
}

class _InsuranceProtectionWidgetState extends State<InsuranceProtectionWidget> {
  // Sample data
  final List<InsurancePolicy> _samplePolicies = [
    InsurancePolicy(
      id: 'POL-2024-001',
      type: 'Health Insurance',
      provider: 'HealthGuard Plus',
      premium: 2400.00,
      coverage: 500000.00,
      status: PolicyStatus.active,
      nextPayment: DateTime(2024, 12, 15),
      expiryDate: DateTime(2025, 11, 30),
      color: const Color(0xFF10B981),
      icon: FIcons.shieldCheck,
    ),
    InsurancePolicy(
      id: 'POL-2024-002',
      type: 'Auto Insurance',
      provider: 'AutoProtect Pro',
      premium: 1200.00,
      coverage: 100000.00,
      status: PolicyStatus.active,
      nextPayment: DateTime(2024, 12, 1),
      expiryDate: DateTime(2025, 6, 15),
      color: const Color(0xFF3B82F6),
      icon: FIcons.car,
    ),
  ];

  final List<Hospital> _sampleHospitals = [
    Hospital(
      id: 'HOS-001',
      name: 'Metropolitan General Hospital',
      address: '123 Health St, New York, NY 10001',
      phone: '(555) 123-4567',
      email: 'info@metrohealth.com',
      website: 'www.metrohealth.com',
      rating: 4.8,
      specialty: 'Cardiology',
      location: 'New York',
      emergencyServices: true,
      insurance: ['HealthGuard Plus', 'AutoProtect Pro'],
      description: 'Leading medical center specializing in cardiovascular care.',
      doctors: [
        Doctor('Dr. Sarah Johnson', 'Cardiologist', '15 years experience'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text(
            'Protection Services',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Manage your insurance policies and healthcare',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 24),

          // Grid Icons
          _buildGridIcons(),

          const SizedBox(height: 32),

          // Dashboard Section
          const Text(
            'Quick Overview',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),

          _buildDashboardSection(),
        ],
      ),
    );
  }

  Widget _buildGridIcons() {
    final items = [
      _GridItem(
        title: 'My Policies',
        icon: FIcons.fileText,
        color: const Color(0xFFDC2626),
        onTap: () => _navigateToDetail(
          PolicyCarouselWidget(
            policies: _samplePolicies,
            onDownloadPolicy: () => _showSnackbar('Policy download started'),
            onPayPremium: () => _showSnackbar('Redirecting to payment...'),
          ),
        ),
      ),
      _GridItem(
        title: 'Hospitals',
        icon: FIcons.hospital,
        color: const Color(0xFFDC2626),
        onTap: () => _navigateToDetail(
          HospitalPartnersWidget(
            hospitals: _sampleHospitals,
            onHospitalSelected: (hospital) => _showSnackbar('Selected: ${hospital.name}'),
            onGetDirections: () => _showSnackbar('Opening directions...'),
            onBookAppointment: () => _showSnackbar('Booking appointment...'),
          ),
        ),
      ),
      _GridItem(
        title: 'Claims',
        icon: FIcons.clipboardList,
        color: const Color(0xFFDC2626),
        onTap: () => _navigateToDetail(
          ClaimsFormWidget(
            onSubmit: (claimData) => _showSnackbar('Claim submitted successfully!'),
            onCancel: () => _showSnackbar('Claim cancelled'),
          ),
        ),
      ),
      _GridItem(
        title: 'Support',
        icon: FIcons.info,
        color: const Color(0xFFDC2626),
        onTap: () => _showSnackbar('Support center coming soon...'),
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: item.onTap,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: item.color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    item.icon,
                    size: 32,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1E293B),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDashboardSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: DashboardWidget(
        activePoliciesCount: _samplePolicies.where((p) => p.status == PolicyStatus.active).length,
        hospitalPartnersCount: _sampleHospitals.length,
        claimsThisYearCount: 2,
        totalCoverage: '\$1.6M',
        onNavigate: (index) {
          // Handle navigation within SDK
          switch (index) {
            case 1:
              _navigateToDetail(PolicyCarouselWidget(
                policies: _samplePolicies,
                onDownloadPolicy: () => _showSnackbar('Policy download started'),
                onPayPremium: () => _showSnackbar('Redirecting to payment...'),
              ));
              break;
            case 2:
              _navigateToDetail(HospitalPartnersWidget(
                hospitals: _sampleHospitals,
                onHospitalSelected: (hospital) => _showSnackbar('Selected: ${hospital.name}'),
                onGetDirections: () => _showSnackbar('Opening directions...'),
                onBookAppointment: () => _showSnackbar('Booking appointment...'),
              ));
              break;
            case 3:
              _navigateToDetail(ClaimsFormWidget(
                onSubmit: (claimData) => _showSnackbar('Claim submitted successfully!'),
                onCancel: () => _showSnackbar('Claim cancelled'),
              ));
              break;
          }
        },
      ),
    );
  }

  void _navigateToDetail(Widget widget) {
    if (this.widget.onNavigateToDetail != null) {
      this.widget.onNavigateToDetail!(widget);
    }
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _GridItem {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  _GridItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}