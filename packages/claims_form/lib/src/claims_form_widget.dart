import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'models/claim_data.dart';

class ClaimsFormWidget extends StatefulWidget {
  final ClaimData? initialData;
  final Function(ClaimData)? onSubmit;
  final VoidCallback? onCancel;
  final List<String> claimTypes;
  final List<String> serviceTypes;

  const ClaimsFormWidget({
    super.key,
    this.initialData,
    this.onSubmit,
    this.onCancel,
    this.claimTypes = const ['Health Insurance', 'Auto Insurance', 'Life Insurance'],
    this.serviceTypes = const [
      'Medical Consultation',
      'Emergency Care',
      'Surgery',
      'Diagnostic Tests',
      'Prescription Medication',
      'Physical Therapy',
      'Mental Health Services',
      'Dental Care',
    ],
  });

  @override
  State<ClaimsFormWidget> createState() => _ClaimsFormWidgetState();
}

class _ClaimsFormWidgetState extends State<ClaimsFormWidget> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;
  bool _isSubmitting = false;

  late ClaimData _claimData;

  // Form controllers
  final _claimantNameController = TextEditingController();
  final _policyNumberController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _dateOfServiceController = TextEditingController();
  final _providerNameController = TextEditingController();
  final _diagnosisController = TextEditingController();
  final _treatmentDescriptionController = TextEditingController();
  final _claimAmountController = TextEditingController();
  final _additionalNotesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _claimData = widget.initialData ?? ClaimData();
    _initializeControllers();
  }

  void _initializeControllers() {
    _claimantNameController.text = _claimData.claimantName ?? '';
    _policyNumberController.text = _claimData.policyNumber ?? '';
    _phoneController.text = _claimData.phone ?? '';
    _emailController.text = _claimData.email ?? '';
    _dateOfServiceController.text = _claimData.dateOfService ?? '';
    _providerNameController.text = _claimData.providerName ?? '';
    _diagnosisController.text = _claimData.diagnosis ?? '';
    _treatmentDescriptionController.text = _claimData.treatmentDescription ?? '';
    _claimAmountController.text = _claimData.claimAmount ?? '';
    _additionalNotesController.text = _claimData.additionalNotes ?? '';
  }

  @override
  void dispose() {
    _claimantNameController.dispose();
    _policyNumberController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _dateOfServiceController.dispose();
    _providerNameController.dispose();
    _diagnosisController.dispose();
    _treatmentDescriptionController.dispose();
    _claimAmountController.dispose();
    _additionalNotesController.dispose();
    super.dispose();
  }

  void _updateClaimData() {
    _claimData
      ..claimantName = _claimantNameController.text
      ..policyNumber = _policyNumberController.text
      ..phone = _phoneController.text
      ..email = _emailController.text
      ..dateOfService = _dateOfServiceController.text
      ..providerName = _providerNameController.text
      ..diagnosis = _diagnosisController.text
      ..treatmentDescription = _treatmentDescriptionController.text
      ..claimAmount = _claimAmountController.text
      ..additionalNotes = _additionalNotesController.text;
  }

  void _handleNext() {
    if (_currentStep < 3) {
      if (_validateCurrentStep()) {
        _updateClaimData();
        setState(() => _currentStep++);
      }
    } else {
      _submitClaim();
    }
  }

  bool _validateCurrentStep() {
    if (_currentStep == 0) {
      return _formKey.currentState?.validate() ?? false;
    } else if (_currentStep == 1) {
      return _formKey.currentState?.validate() ?? false;
    } else if (_currentStep == 2) {
      return _claimData.documents.isNotEmpty;
    } else if (_currentStep == 3) {
      return _claimData.consentGiven;
    }
    return false;
  }

  Future<void> _submitClaim() async {
    if (!_claimData.consentGiven) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide consent to submit the claim')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call
      _updateClaimData();
      widget.onSubmit?.call(_claimData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Claim submitted successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error submitting claim: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    return Padding(
      padding: EdgeInsets.all(isMobile ? 16 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        // Header
        Row(
          children: [
            Icon(
              FIcons.clipboardList,
              size: isMobile ? 24 : 32,
              color: const Color(0xFFDC2626)
            ),
            SizedBox(width: isMobile ? 8 : 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Submit Insurance Claim',
                    style: TextStyle(
                      fontSize: isMobile ? 20 : 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF1E293B),
                    ),
                  ),
                  Text(
                    'Complete the form below to submit your claim',
                    style: TextStyle(
                      fontSize: isMobile ? 14 : 16,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            if (_isSubmitting)
              SizedBox(
                width: isMobile ? 20 : 24,
                height: isMobile ? 20 : 24,
                child: const CircularProgressIndicator(strokeWidth: 2),
              ),
          ],
        ),

        SizedBox(height: isMobile ? 20 : 32),

        // Progress Indicator
        Container(
          padding: EdgeInsets.all(isMobile ? 12 : 20),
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
          child: Row(
            children: [
              _buildStepIndicator(0, 'Personal', _currentStep >= 0, isMobile),
              Expanded(child: _buildStepConnector(_currentStep > 0, isMobile)),
              _buildStepIndicator(1, 'Details', _currentStep >= 1, isMobile),
              Expanded(child: _buildStepConnector(_currentStep > 1, isMobile)),
              _buildStepIndicator(2, 'Documents', _currentStep >= 2, isMobile),
              Expanded(child: _buildStepConnector(_currentStep > 2, isMobile)),
              _buildStepIndicator(3, 'Review', _currentStep >= 3, isMobile),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Form Content
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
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
            child: Form(
              key: _formKey,
              child: _buildStepContent(),
            ),
          ),
        ),

        const SizedBox(height: 24),

        // Navigation Buttons
        Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: FButton(
                  style: FButtonStyle.ghost(),
                  onPress: _isSubmitting ? null : () => setState(() => _currentStep--),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(FIcons.arrowLeft, size: 20),
                      SizedBox(width: 8),
                      Text('Previous'),
                    ],
                  ),
                ),
              ),
            if (_currentStep > 0) const SizedBox(width: 16),
            Expanded(
              child: FButton(
                onPress: _isSubmitting ? null : _handleNext,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isSubmitting)
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    else ...[
                      Text(_currentStep == 3 ? 'Submit Claim' : 'Next'),
                      const SizedBox(width: 8),
                      Icon(_currentStep == 3 ? FIcons.send : FIcons.arrowRight, size: 20),
                    ],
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

  Widget _buildStepIndicator(int stepIndex, String title, bool isActive, bool isMobile) {
    final isCompleted = _currentStep > stepIndex;
    final isCurrent = _currentStep == stepIndex;

    return Column(
      children: [
        Container(
          width: isMobile ? 28 : 40,
          height: isMobile ? 28 : 40,
          decoration: BoxDecoration(
            color: isCompleted || isCurrent ? const Color(0xFFDC2626) : const Color(0xFFE2E8F0),
            shape: BoxShape.circle,
          ),
          child: Icon(
            isCompleted ? FIcons.check : FIcons.circle,
            color: isCompleted || isCurrent ? Colors.white : const Color(0xFF64748B),
            size: isMobile ? 14 : 20,
          ),
        ),
        SizedBox(height: isMobile ? 4 : 8),
        Text(
          title,
          style: TextStyle(
            fontSize: isMobile ? 10 : 12,
            fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
            color: isCurrent ? const Color(0xFFDC2626) : const Color(0xFF64748B),
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector(bool isActive, bool isMobile) {
    return Container(
      height: isMobile ? 1.5 : 2,
      margin: EdgeInsets.only(bottom: isMobile ? 16 : 24),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFDC2626) : const Color(0xFFE2E8F0),
        borderRadius: BorderRadius.circular(1),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return _buildPersonalInfoStep();
      case 1:
        return _buildClaimDetailsStep();
      case 2:
        return _buildDocumentsStep();
      case 3:
        return _buildReviewStep();
      default:
        return Container();
    }
  }

  Widget _buildPersonalInfoStep() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Personal Information',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),

          _buildTextField(
            controller: _claimantNameController,
            label: 'Full Name',
            hint: 'Enter your full name',
            validator: (value) => value?.isEmpty == true ? 'Name is required' : null,
          ),

          const SizedBox(height: 16),

          _buildTextField(
            controller: _policyNumberController,
            label: 'Policy Number',
            hint: 'Enter your policy number',
            validator: (value) => value?.isEmpty == true ? 'Policy number is required' : null,
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _phoneController,
                  label: 'Phone Number',
                  hint: '(555) 123-4567',
                  validator: (value) => value?.isEmpty == true ? 'Phone number is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _emailController,
                  label: 'Email Address',
                  hint: 'john.doe@email.com',
                  validator: (value) {
                    if (value?.isEmpty == true) return 'Email is required';
                    if (!value!.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _buildDropdownField(
            label: 'Claim Type',
            value: _claimData.claimType ?? widget.claimTypes.first,
            items: widget.claimTypes,
            onChanged: (value) => setState(() => _claimData.claimType = value),
          ),
        ],
      ),
    );
  }

  Widget _buildClaimDetailsStep() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Claim Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _dateOfServiceController,
                  label: 'Date of Service',
                  hint: 'MM/DD/YYYY',
                  validator: (value) => value?.isEmpty == true ? 'Date is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildTextField(
                  controller: _providerNameController,
                  label: 'Provider Name',
                  hint: 'Hospital or doctor name',
                  validator: (value) => value?.isEmpty == true ? 'Provider name is required' : null,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          _buildDropdownField(
            label: 'Service Type',
            value: _claimData.serviceType ?? widget.serviceTypes.first,
            items: widget.serviceTypes,
            onChanged: (value) => setState(() => _claimData.serviceType = value),
          ),

          const SizedBox(height: 16),

          _buildTextField(
            controller: _diagnosisController,
            label: 'Diagnosis',
            hint: 'Medical diagnosis or condition',
            validator: (value) => value?.isEmpty == true ? 'Diagnosis is required' : null,
          ),

          const SizedBox(height: 16),

          _buildTextField(
            controller: _treatmentDescriptionController,
            label: 'Treatment Description',
            hint: 'Describe the treatment received',
            maxLines: 3,
            validator: (value) => value?.isEmpty == true ? 'Treatment description is required' : null,
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildTextField(
                  controller: _claimAmountController,
                  label: 'Claim Amount',
                  hint: '\$0.00',
                  validator: (value) => value?.isEmpty == true ? 'Amount is required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Row(
                  children: [
                    Checkbox(
                      value: _claimData.emergencyTreatment,
                      onChanged: (value) => setState(() => _claimData.emergencyTreatment = value ?? false),
                    ),
                    const Expanded(
                      child: Text(
                        'Emergency Treatment',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentsStep() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Supporting Documents',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE2E8F0), width: 2, style: BorderStyle.solid),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: [
                const Icon(FIcons.upload, size: 48, color: Color(0xFF64748B)),
                const SizedBox(height: 16),
                const Text(
                  'Upload supporting documents',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Medical bills, receipts, and other relevant documents',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 16),
                FButton(
                  onPress: () {
                    setState(() {
                      _claimData.documents = [..._claimData.documents, 'Sample Document ${_claimData.documents.length + 1}.pdf'];
                    });
                  },
                  child: const Text('Choose Files'),
                ),
              ],
            ),
          ),

          if (_claimData.documents.isNotEmpty) ...[
            const SizedBox(height: 16),
            const Text(
              'Uploaded Documents:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 8),
            ...(_claimData.documents.map((doc) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(FIcons.fileText, color: Color(0xFFDC2626)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(doc)),
                  IconButton(
                    icon: const Icon(FIcons.trash2, color: Color(0xFFEF4444)),
                    onPressed: () {
                      setState(() {
                        _claimData.documents = _claimData.documents.where((d) => d != doc).toList();
                      });
                    },
                  ),
                ],
              ),
            ))),
          ],
        ],
      ),
    );
  }

  Widget _buildReviewStep() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Review & Submit',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 24),

          _buildReviewSection('Personal Information', [
            'Name: ${_claimantNameController.text}',
            'Policy: ${_policyNumberController.text}',
            'Phone: ${_phoneController.text}',
            'Email: ${_emailController.text}',
            'Claim Type: ${_claimData.claimType}',
          ]),

          const SizedBox(height: 16),

          _buildReviewSection('Claim Details', [
            'Date of Service: ${_dateOfServiceController.text}',
            'Provider: ${_providerNameController.text}',
            'Service Type: ${_claimData.serviceType}',
            'Diagnosis: ${_diagnosisController.text}',
            'Amount: ${_claimAmountController.text}',
            'Emergency: ${_claimData.emergencyTreatment ? "Yes" : "No"}',
          ]),

          const SizedBox(height: 16),

          _buildReviewSection('Documents', [
            '${_claimData.documents.length} document(s) uploaded',
            ..._claimData.documents,
          ]),

          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _claimData.consentGiven,
                onChanged: (value) => setState(() => _claimData.consentGiven = value ?? false),
              ),
              const Expanded(
                child: Text(
                  'I hereby certify that the information provided is true and accurate to the best of my knowledge. I authorize the release of medical information necessary to process this claim.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF64748B),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewSection(String title, List<String> items) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 8),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 2),
            child: Text(
              item,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF64748B),
              ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E293B),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFE2E8F0)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              onChanged: onChanged,
              isExpanded: true,
              items: items.map((item) => DropdownMenuItem(
                value: item,
                child: Text(item),
              )).toList(),
            ),
          ),
        ),
      ],
    );
  }
}