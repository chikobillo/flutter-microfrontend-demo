import 'package:flutter/material.dart';
import 'package:insurance_sdk/insurance_sdk.dart';

class ProtectionScreen extends StatelessWidget {
  final Widget? protectionDetailWidget;
  final Function(Widget) onNavigateToDetail;

  const ProtectionScreen({
    super.key,
    this.protectionDetailWidget,
    required this.onNavigateToDetail,
  });

  @override
  Widget build(BuildContext context) {
    // If we have a detail widget for protection, show it instead
    if (protectionDetailWidget != null) {
      return protectionDetailWidget!;
    }

    return InsuranceProtectionWidget(
      onNavigateToDetail: onNavigateToDetail,
    );
  }
}