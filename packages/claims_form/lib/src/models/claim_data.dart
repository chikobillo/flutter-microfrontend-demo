class ClaimData {
  String? claimantName;
  String? policyNumber;
  String? phone;
  String? email;
  String? claimType;
  String? dateOfService;
  String? providerName;
  String? serviceType;
  String? diagnosis;
  String? treatmentDescription;
  String? claimAmount;
  String? additionalNotes;
  bool emergencyTreatment;
  bool consentGiven;
  List<String> documents;

  ClaimData({
    this.claimantName,
    this.policyNumber,
    this.phone,
    this.email,
    this.claimType,
    this.dateOfService,
    this.providerName,
    this.serviceType,
    this.diagnosis,
    this.treatmentDescription,
    this.claimAmount,
    this.additionalNotes,
    this.emergencyTreatment = false,
    this.consentGiven = false,
    this.documents = const [],
  });

  bool get isPersonalInfoComplete {
    return claimantName?.isNotEmpty == true &&
        policyNumber?.isNotEmpty == true &&
        phone?.isNotEmpty == true &&
        email?.isNotEmpty == true &&
        claimType?.isNotEmpty == true;
  }

  bool get isClaimDetailsComplete {
    return dateOfService?.isNotEmpty == true &&
        providerName?.isNotEmpty == true &&
        serviceType?.isNotEmpty == true &&
        diagnosis?.isNotEmpty == true &&
        treatmentDescription?.isNotEmpty == true &&
        claimAmount?.isNotEmpty == true;
  }

  bool get isDocumentsComplete {
    return documents.isNotEmpty;
  }

  bool get isComplete {
    return isPersonalInfoComplete && isClaimDetailsComplete && isDocumentsComplete && consentGiven;
  }
}