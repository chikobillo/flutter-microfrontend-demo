import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'models/insurance_policy.dart';

class PolicyCarouselWidget extends StatefulWidget {
  final List<InsurancePolicy> policies;
  final VoidCallback? onDownloadPolicy;
  final VoidCallback? onPayPremium;

  const PolicyCarouselWidget({
    super.key,
    required this.policies,
    this.onDownloadPolicy,
    this.onPayPremium,
  });

  @override
  State<PolicyCarouselWidget> createState() => _PolicyCarouselWidgetState();
}

class _PolicyCarouselWidgetState extends State<PolicyCarouselWidget> {
  final PageController _pageController = PageController(viewportFraction: 0.85);
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.policies.isEmpty) {
      return const Center(
        child: Text('No policies available'),
      );
    }

    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return SingleChildScrollView(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text(
            'My Insurance Policies',
            style: TextStyle(
              fontSize: isMobile ? 24 : 28,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${widget.policies.length} active policies',
            style: TextStyle(
              fontSize: isMobile ? 14 : 16,
              color: const Color(0xFF64748B),
            ),
          ),
          SizedBox(height: isMobile ? 24 : 32),

          // Policy Carousel
          SizedBox(
            height: isMobile ? 200 : 280,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemCount: widget.policies.length,
              itemBuilder: (context, index) {
                final policy = widget.policies[index];
                final isActive = index == _currentIndex;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: isActive ? 0 : (isMobile ? 8 : 12),
                  ),
                  child: PolicyCard(
                    policy: policy,
                    isActive: isActive,
                    isMobile: isMobile,
                  ),
                );
              },
            ),
          ),

          SizedBox(height: isMobile ? 16 : 24),

          // Page Indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.policies.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: index == _currentIndex ? 24 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == _currentIndex
                      ? const Color(0xFFDC2626)
                      : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),

          SizedBox(height: isMobile ? 24 : 32),

          // Policy Details
          Container(
            padding: EdgeInsets.all(isMobile ? 16 : 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0F000000),
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: PolicyDetails(
              policy: widget.policies[_currentIndex],
              isMobile: isMobile,
            ),
          ),

          SizedBox(height: isMobile ? 16 : 24),

          // Actions
          isMobile
              ? Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FButton(
                        style: FButtonStyle.ghost(),
                        onPress: widget.onDownloadPolicy,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(FIcons.download, size: 20),
                            SizedBox(width: 8),
                            Text('Download Policy'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FButton(
                        onPress: widget.onPayPremium,
                        style: FButtonStyle.destructive(),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(FIcons.creditCard, size: 20),
                            SizedBox(width: 8),
                            Text('Pay Premium'),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: FButton(
                        style: FButtonStyle.ghost(),
                        onPress: widget.onDownloadPolicy,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(FIcons.download, size: 20),
                            SizedBox(width: 8),
                            Text('Download Policy'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FButton(
                        onPress: widget.onPayPremium,
                        style: FButtonStyle.destructive(),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(FIcons.creditCard, size: 20),
                            SizedBox(width: 8),
                            Text('Pay Premium'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
        ],
      ),
    );
  }
}

class PolicyCard extends StatelessWidget {
  final InsurancePolicy policy;
  final bool isActive;
  final bool isMobile;

  const PolicyCard({
    super.key,
    required this.policy,
    required this.isActive,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            policy.color,
            policy.color.withOpacity(0.8),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: policy.color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(isMobile ? 6 : 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    policy.icon,
                    color: Colors.white,
                    size: isMobile ? 20 : 24,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 8 : 12,
                    vertical: isMobile ? 4 : 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    policy.status.displayName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 10 : 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: isMobile ? 12 : 16),
            Text(
              policy.type,
              style: TextStyle(
                color: Colors.white,
                fontSize: isMobile ? 18 : 20,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              policy.provider,
              style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: isMobile ? 12 : 14,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: isMobile ? 8 : 16),
            if (!isMobile) ...[
              Text(
                'Policy #${policy.id}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 8),
            ],
            Row(
              children: [
                Text(
                  'Coverage: ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: isMobile ? 12 : 14,
                  ),
                ),
                Expanded(
                  child: Text(
                    '\$${policy.coverage.toStringAsFixed(0)}',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: isMobile ? 16 : 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PolicyDetails extends StatelessWidget {
  final InsurancePolicy policy;
  final bool isMobile;

  const PolicyDetails({
    super.key,
    required this.policy,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              policy.icon,
              color: policy.color,
              size: isMobile ? 20 : 24,
            ),
            SizedBox(width: isMobile ? 8 : 12),
            Expanded(
              child: Text(
                policy.type,
                style: TextStyle(
                  fontSize: isMobile ? 18 : 20,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: isMobile ? 12 : 16),

        _buildDetailRow('Policy Number', policy.id),
        _buildDetailRow('Provider', policy.provider),
        _buildDetailRow('Annual Premium', '\$${policy.premium.toStringAsFixed(2)}'),
        _buildDetailRow('Coverage Amount', '\$${policy.coverage.toStringAsFixed(0)}'),
        _buildDetailRow('Next Payment', _formatDate(policy.nextPayment)),
        _buildDetailRow('Expiry Date', _formatDate(policy.expiryDate)),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: policy.status == PolicyStatus.active
                ? const Color(0xFF10B981).withOpacity(0.1)
                : const Color(0xFFF59E0B).withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                policy.status == PolicyStatus.active
                    ? FIcons.circleCheck
                    : FIcons.triangleAlert,
                color: policy.status == PolicyStatus.active
                    ? const Color(0xFF10B981)
                    : const Color(0xFFF59E0B),
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  policy.status == PolicyStatus.active
                      ? 'Policy is active and up to date'
                      : 'Renewal required by ${_formatDate(policy.expiryDate)}',
                  style: TextStyle(
                    color: policy.status == PolicyStatus.active
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 6 : 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: isMobile ? 100 : 120,
            child: Text(
              label,
              style: TextStyle(
                color: const Color(0xFF64748B),
                fontSize: isMobile ? 12 : 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: const Color(0xFF1E293B),
                fontSize: isMobile ? 12 : 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
