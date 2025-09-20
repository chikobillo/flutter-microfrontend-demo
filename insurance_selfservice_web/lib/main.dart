import 'package:dashboard/dashboard.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:policy_carousel/policy_carousel.dart';
import 'package:hospital_partners/hospital_partners.dart';
import 'package:claims_form/claims_form.dart';

void main() {
  runApp(const InsuranceSelfServiceApp());
}

class InsuranceSelfServiceApp extends StatelessWidget {
  const InsuranceSelfServiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Insurance Self Service',
      builder: (context, child) => FTheme(
        data: FThemes.zinc.light,
        child: child!,
      ),
      home: const MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<NavigationItem> _navigationItems = [
    NavigationItem(
      icon: FIcons.layoutDashboard,
      label: 'Dashboard',
    ),
    NavigationItem(
      icon: FIcons.fileText,
      label: 'My Policies',
    ),
    NavigationItem(
      icon: FIcons.hospital,
      label: 'Hospital Partners',
    ),
    NavigationItem(
      icon: FIcons.clipboardList,
      label: 'Claims',
    ),
  ];

  // Sample data for components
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
      color: const Color(0xFFDC2626),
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
      color: const Color(0xFFDC2626),
      icon: FIcons.car,
    ),
    InsurancePolicy(
      id: 'POL-2024-003',
      type: 'Life Insurance',
      provider: 'LifeSecure',
      premium: 3600.00,
      coverage: 1000000.00,
      status: PolicyStatus.pendingRenewal,
      nextPayment: DateTime(2024, 12, 30),
      expiryDate: DateTime(2025, 1, 15),
      color: const Color(0xFFDC2626),
      icon: FIcons.heart,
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
      insurance: ['HealthGuard Plus', 'AutoProtect Pro', 'LifeSecure'],
      description: 'Leading medical center specializing in cardiovascular care with state-of-the-art facilities.',
      doctors: [
        Doctor('Dr. Sarah Johnson', 'Cardiologist', '15 years experience'),
        Doctor('Dr. Michael Chen', 'Cardiac Surgeon', '20 years experience'),
        Doctor('Dr. Emily Davis', 'Interventional Cardiologist', '12 years experience'),
      ],
    ),
    Hospital(
      id: 'HOS-002',
      name: 'Children\'s Medical Center',
      address: '456 Care Ave, Los Angeles, CA 90210',
      phone: '(555) 234-5678',
      email: 'info@childrensmedicine.com',
      website: 'www.childrensmedicine.com',
      rating: 4.9,
      specialty: 'Pediatrics',
      location: 'Los Angeles',
      emergencyServices: true,
      insurance: ['HealthGuard Plus', 'LifeSecure'],
      description: 'Premier pediatric hospital providing comprehensive care for children of all ages.',
      doctors: [
        Doctor('Dr. Jennifer Adams', 'Pediatrician', '18 years experience'),
        Doctor('Dr. Robert Kim', 'Pediatric Surgeon', '22 years experience'),
        Doctor('Dr. Lisa Martinez', 'Pediatric Oncologist', '14 years experience'),
      ],
    ),
    Hospital(
      id: 'HOS-003',
      name: 'Neuro Institute of Excellence',
      address: '789 Brain Blvd, Chicago, IL 60601',
      phone: '(555) 345-6789',
      email: 'contact@neuroinstitute.com',
      website: 'www.neuroinstitute.com',
      rating: 4.7,
      specialty: 'Neurology',
      location: 'Chicago',
      emergencyServices: false,
      insurance: ['HealthGuard Plus', 'AutoProtect Pro'],
      description: 'Specialized neurological care center with advanced diagnostic and treatment capabilities.',
      doctors: [
        Doctor('Dr. William Thompson', 'Neurologist', '25 years experience'),
        Doctor('Dr. Maria Rodriguez', 'Neurosurgeon', '19 years experience'),
        Doctor('Dr. James Wilson', 'Neurologist', '16 years experience'),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: Column(
        children: [
          // Header
          Container(
            color: const Color(0xFFDC2626),
            child: FHeader(
              title: Row(
                children: [
                  const Icon(
                    FIcons.shield,
                    size: 32,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Insurance Self Service',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              suffixes: [
                FButton(
                  style: FButtonStyle.ghost(),
                  onPress: () {},
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(FIcons.user, size: 20),
                      SizedBox(width: 8),
                      Text('John Doe'),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                FButton(
                  style: FButtonStyle.ghost(),
                  onPress: () {},
                  child: const Icon(FIcons.logOut, size: 20),
                ),
              ],
            ),
          ),

          // ForUI-Style Navigation
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Color(0xFFE2E8F0)),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: _navigationItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;
                  final isSelected = _selectedIndex == index;

                  return Padding(
                    padding: const EdgeInsets.only(right: 32),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedIndex = index),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: isSelected ? const Color(0xFFDC2626) : Colors.transparent,
                              width: 2,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.icon,
                              size: 16,
                              color: isSelected ? const Color(0xFFDC2626) : const Color(0xFF64748B),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              item.label,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                color: isSelected ? const Color(0xFFDC2626) : const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Content
          Expanded(
            child: IndexedStack(
              index: _selectedIndex,
              children: [
                DashboardWidget(
                  activePoliciesCount: _samplePolicies.where((p) => p.status == PolicyStatus.active).length,
                  hospitalPartnersCount: _sampleHospitals.length,
                  claimsThisYearCount: 2,
                  totalCoverage: '\$1.6M',
                  onNavigate: (index) => setState(() => _selectedIndex = index),
                ),
                _buildPolicyCarousel(),
                _buildHospitalPartners(),
                _buildClaimsForm(),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildPolicyCarousel() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: PolicyCarouselWidget(
        policies: _samplePolicies,
        onDownloadPolicy: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Policy download started')),
          );
        },
        onPayPremium: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Redirecting to payment gateway...')),
          );
        },
      ),
    );
  }

  Widget _buildHospitalPartners() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: HospitalPartnersWidget(
        hospitals: _sampleHospitals,
        onHospitalSelected: (hospital) {
          print('Selected hospital: ${hospital.name}');
        },
        onGetDirections: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Opening directions in maps...')),
          );
        },
        onBookAppointment: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Booking appointment...')),
          );
        },
      ),
    );
  }

  Widget _buildClaimsForm() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: ClaimsFormWidget(
        onSubmit: (claimData) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Claim submitted successfully!')),
          );
          print('Claim submitted: ${claimData.claimantName}');
        },
        onCancel: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Claim submission cancelled')),
          );
        },
      ),
    );
  }
}

class NavigationItem {
  final IconData icon;
  final String label;

  NavigationItem({
    required this.icon,
    required this.label,
  });
}
