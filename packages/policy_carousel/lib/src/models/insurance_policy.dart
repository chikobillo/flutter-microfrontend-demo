import 'package:flutter/material.dart';

class InsurancePolicy {
  final String id;
  final String type;
  final String provider;
  final double premium;
  final double coverage;
  final PolicyStatus status;
  final DateTime nextPayment;
  final DateTime expiryDate;
  final Color color;
  final IconData icon;

  InsurancePolicy({
    required this.id,
    required this.type,
    required this.provider,
    required this.premium,
    required this.coverage,
    required this.status,
    required this.nextPayment,
    required this.expiryDate,
    required this.color,
    required this.icon,
  });
}

enum PolicyStatus {
  active('Active'),
  pendingRenewal('Renewal Required'),
  expired('Expired');

  const PolicyStatus(this.displayName);
  final String displayName;
}