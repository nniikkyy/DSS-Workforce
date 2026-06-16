import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../app/app_theme.dart';
import '../../../core/models/picked_document.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_primary_button.dart';
import '../models/employee_form_data.dart';
import '../services/document_picker_service.dart';
import '../services/submission_service.dart';
import '../widgets/document_upload_tile.dart';
import '../../../core/widgets/app_section_card.dart';
import 'success_screen.dart';

class EmployeeOnboardingScreen extends StatefulWidget {
  const EmployeeOnboardingScreen({super.key});

  @override
  State<EmployeeOnboardingScreen> createState() =>
      _EmployeeOnboardingScreenState();
}

class _EmployeeOnboardingScreenState extends State<EmployeeOnboardingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _submissionService = SubmissionService();
  final _pickerService = DocumentPickerService();

  final _employeeCodeController = TextEditingController();
  final _dateOfJoiningController = TextEditingController();
  final _designationController = TextEditingController();
  final _employeeNameController = TextEditingController();
  final _fathersNameController = TextEditingController();
  final _mothersNameController = TextEditingController();
  final _husbandWifeNameController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _mobileController = TextEditingController();
  final _emergencyContactController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _panController = TextEditingController();
  final _uanController = TextEditingController();
  final _esicController = TextEditingController();
  final _accountHolderController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ifscController = TextEditingController();
  final _branchNameController = TextEditingController();
  final _presentAddressController = TextEditingController();
  final _permanentAddressController = TextEditingController();

  final Map<EmployeeDocumentType, PickedDocument> _documents = {};
  final Map<EmployeeDocumentType, String> _documentErrors = {};

  bool _isSubmitting = false;
  String? _gender;
  String? _maritalStatus;
  String? _bloodGroup;

  final List<String> _genders = const ['Male', 'Female', 'Other'];
  final List<String> _maritalStatuses = const [
    'Single',
    'Married',
    'Divorced',
    'Widowed',
  ];
  final List<String> _bloodGroups = const [
    'A+',
    'A-',
    'B+',
    'B-',
    'O+',
    'O-',
    'AB+',
    'AB-',
  ];

  @override
  void dispose() {
    _employeeCodeController.dispose();
    _dateOfJoiningController.dispose();
    _designationController.dispose();
    _employeeNameController.dispose();
    _fathersNameController.dispose();
    _mothersNameController.dispose();
    _husbandWifeNameController.dispose();
    _dateOfBirthController.dispose();
    _mobileController.dispose();
    _emergencyContactController.dispose();
    _aadhaarController.dispose();
    _panController.dispose();
    _uanController.dispose();
    _esicController.dispose();
    _accountHolderController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ifscController.dispose();
    _branchNameController.dispose();
    _presentAddressController.dispose();
    _permanentAddressController.dispose();
    super.dispose();
  }

  double get _progress {
    final requiredValues = [
      _dateOfJoiningController.text,
      _designationController.text,
      _employeeNameController.text,
      _fathersNameController.text,
      _mothersNameController.text,
      _maritalStatus,
      _dateOfBirthController.text,
      _gender,
      _bloodGroup,
      _mobileController.text,
      _emergencyContactController.text,
      _aadhaarController.text,
      _panController.text,
      _uanController.text,
      _esicController.text,
      _accountHolderController.text,
      _bankNameController.text,
      _accountNumberController.text,
      _ifscController.text,
      _branchNameController.text,
      _presentAddressController.text,
      _permanentAddressController.text,
    ];

    final filled =
        requiredValues
            .where(
              (value) => value != null && value.toString().trim().isNotEmpty,
            )
            .length +
        _documents.length;
    final total = requiredValues.length + EmployeeDocumentType.values.length;
    return total == 0 ? 0 : filled / total;
  }

  Future<void> _selectDate(TextEditingController controller) async {
    final initialDate = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now().add(const Duration(days: 3650)),
      initialDate: initialDate,
    );
    if (picked != null) {
      setState(() {
        controller.text = DateFormat('dd MMM yyyy').format(picked);
      });
    }
  }

  Future<void> _pickDocument(
    EmployeeDocumentType type,
    Future<PickedDocument?> Function() picker,
  ) async {
    try {
      final picked = await picker();
      if (!mounted || picked == null) return;
      setState(() {
        _documents[type] = picked;
        _documentErrors.remove(type);
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _documentErrors[type] = error
            .toString()
            .replaceFirst('Exception: ', '')
            .replaceFirst('StateError: ', '');
      });
    }
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    setState(() => _documentErrors.clear());

    if (!(_formKey.currentState?.validate() ?? false)) return;

    for (final type in EmployeeDocumentType.values) {
      if (!_documents.containsKey(type)) {
        _documentErrors[type] = '${type.label} is required';
      }
    }

    if (_documentErrors.isNotEmpty) {
      setState(() {});
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final formData = EmployeeFormData(
        employeeCode: _employeeCodeController.text.trim(),
        dateOfJoining: _dateOfJoiningController.text.trim(),
        designation: _designationController.text.trim(),
        employeeFullName: _employeeNameController.text.trim(),
        fathersName: _fathersNameController.text.trim(),
        mothersName: _mothersNameController.text.trim(),
        maritalStatus: _maritalStatus ?? '',
        husbandWifeName: _husbandWifeNameController.text.trim(),
        dateOfBirth: _dateOfBirthController.text.trim(),
        gender: _gender ?? '',
        bloodGroup: _bloodGroup ?? '',
        mobileNumber: _mobileController.text.trim(),
        emergencyContactNumber: _emergencyContactController.text.trim(),
        aadhaarNumber: _aadhaarController.text.trim(),
        panNumber: _panController.text.trim().toUpperCase(),
        uanNumber: _uanController.text.trim(),
        esicNumber: _esicController.text.trim(),
        accountHolderName: _accountHolderController.text.trim(),
        bankName: _bankNameController.text.trim(),
        accountNumber: _accountNumberController.text.trim(),
        ifscCode: _ifscController.text.trim().toUpperCase(),
        branchName: _branchNameController.text.trim(),
        presentAddress: _presentAddressController.text.trim(),
        permanentAddress: _permanentAddressController.text.trim(),
        documents: Map<EmployeeDocumentType, PickedDocument>.from(_documents),
      );

      await _submissionService.submit(formData);

      if (!mounted) return;

      _clearForm();

      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => SuccessScreen(
            onAddAnother: () => Navigator.of(context).pop(),
            onReturnDashboard: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Submission failed: ${error.toString().replaceFirst('Exception: ', '')}',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _isSubmitting = false);
    }
  }

  void _clearForm() {
    _employeeCodeController.clear();
    _dateOfJoiningController.clear();
    _designationController.clear();
    _employeeNameController.clear();
    _fathersNameController.clear();
    _mothersNameController.clear();
    _husbandWifeNameController.clear();
    _dateOfBirthController.clear();
    _mobileController.clear();
    _emergencyContactController.clear();
    _aadhaarController.clear();
    _panController.clear();
    _uanController.clear();
    _esicController.clear();
    _accountHolderController.clear();
    _bankNameController.clear();
    _accountNumberController.clear();
    _ifscController.clear();
    _branchNameController.clear();
    _presentAddressController.clear();
    _permanentAddressController.clear();
    _documents.clear();
    _documentErrors.clear();
    _gender = null;
    _maritalStatus = null;
    _bloodGroup = null;
  }

  Widget _fieldGrid(List<Widget> children) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 700;
        final width = isWide
            ? (constraints.maxWidth - 20) / 2
            : constraints.maxWidth;
        return Wrap(
          spacing: 20,
          runSpacing: 20,
          children: children
              .map((child) => SizedBox(width: width, child: child))
              .toList(),
        );
      },
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
    String? Function(String?)? validator,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      readOnly: readOnly,
      onTap: onTap,
      textCapitalization: textCapitalization,
      onChanged: (_) => setState(() {}),
      validator: validator ?? (value) => Validators.requiredField(value, label),
      style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }

  Widget _dropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: (selected) => setState(() => onChanged(selected)),
      validator: (selected) =>
          selected == null || selected.isEmpty ? '$label is required' : null,
      style: GoogleFonts.inter(
        fontWeight: FontWeight.w600,
        fontSize: 15,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final width = MediaQuery.of(context).size.width;
    final horizontalPadding = width > 900 ? 64.0 : 20.0;
    final pctInt = (_progress * 100).round();

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF08111F)
          : const Color(0xFFF4F7FB),
      appBar: AppBar(
        title: Text(
          'Onboarding Form',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
            fontSize: 16,
          ),
        ),
        centerTitle: false,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: LinearProgressIndicator(
            value: _progress,
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(
              isDark ? const Color(0xFF2DD4BF) : const Color(0xFF0F9F8F),
            ),
            minHeight: 2,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: 24,
          ),
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(8),
                boxShadow: AppTheme.softShadow,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(22),
                      child: Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                            child: CircularProgressIndicator(
                              value: _progress,
                              strokeWidth: 4,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF00FFD1),
                              ),
                              backgroundColor: Colors.white.withValues(
                                alpha: 0.1,
                              ),
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Completion $pctInt%',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF2DD4BF),
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                    letterSpacing: 0,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Please fill in all required fields accurately.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.7),
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader(
              'Biographic Data',
              Icons.person_rounded,
              const Color(0xFF0F9F8F),
            ),
            AppSectionCard(
              title: 'Personal Information',
              icon: Icons.badge_outlined,
              accentColor: const Color(0xFF0F9F8F),
              child: _fieldGrid([
                _textField(
                  controller: _employeeCodeController,
                  label: 'Employee ID',
                  validator: (_) => null,
                ),
                _textField(
                  controller: _dateOfJoiningController,
                  label: 'Joining Date',
                  readOnly: true,
                  onTap: () => _selectDate(_dateOfJoiningController),
                ),
                _textField(
                  controller: _designationController,
                  label: 'Job Title',
                ),
                _textField(
                  controller: _employeeNameController,
                  label: 'Legal Full Name',
                  textCapitalization: TextCapitalization.words,
                ),
                _textField(
                  controller: _dateOfBirthController,
                  label: 'Date of Birth',
                  readOnly: true,
                  onTap: () => _selectDate(_dateOfBirthController),
                ),
                _dropdown(
                  label: 'Gender',
                  value: _gender,
                  items: _genders,
                  onChanged: (value) => _gender = value,
                ),
                _dropdown(
                  label: 'Blood Group',
                  value: _bloodGroup,
                  items: _bloodGroups,
                  onChanged: (value) => _bloodGroup = value,
                ),
                _textField(
                  controller: _mobileController,
                  label: 'Mobile Contact',
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: Validators.mobileNumber,
                ),
              ]),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader(
              'Family & Identity',
              Icons.family_restroom_rounded,
              const Color(0xFF2563EB),
            ),
            AppSectionCard(
              title: 'Relations & Status',
              icon: Icons.groups_2_outlined,
              accentColor: const Color(0xFF2563EB),
              child: _fieldGrid([
                _textField(
                  controller: _fathersNameController,
                  label: 'Father\'s Name',
                  textCapitalization: TextCapitalization.words,
                ),
                _textField(
                  controller: _mothersNameController,
                  label: 'Mother\'s Name',
                  textCapitalization: TextCapitalization.words,
                ),
                _dropdown(
                  label: 'Marital Status',
                  value: _maritalStatus,
                  items: _maritalStatuses,
                  onChanged: (value) => _maritalStatus = value,
                ),
                _textField(
                  controller: _husbandWifeNameController,
                  label: 'Spouse Name (if applicable)',
                  textCapitalization: TextCapitalization.words,
                  validator: (_) => null,
                ),
              ]),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader(
              'Financial & Tax',
              Icons.account_balance_wallet_rounded,
              const Color(0xFF6D5BD0),
            ),
            AppSectionCard(
              title: 'Accounts & KYC',
              icon: Icons.account_balance_outlined,
              accentColor: const Color(0xFF6D5BD0),
              child: _fieldGrid([
                _textField(
                  controller: _aadhaarController,
                  label: 'Aadhaar (12-Digit)',
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                  ],
                  validator: Validators.aadhaarNumber,
                ),
                _textField(
                  controller: _panController,
                  label: 'PAN Card (Alphanumeric)',
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    UpperCaseTextFormatter(),
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: Validators.panNumber,
                ),
                _textField(
                  controller: _accountNumberController,
                  label: 'Bank Account Number',
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                _textField(
                  controller: _ifscController,
                  label: 'Bank IFSC Code',
                  textCapitalization: TextCapitalization.characters,
                  inputFormatters: [
                    UpperCaseTextFormatter(),
                    FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                    LengthLimitingTextInputFormatter(11),
                  ],
                  validator: Validators.ifscCode,
                ),
              ]),
            ),
            const SizedBox(height: 32),

            _buildSectionHeader(
              'Documentation',
              Icons.cloud_upload_rounded,
              const Color(0xFFD9487D),
            ),
            AppSectionCard(
              title: 'Upload Credentials',
              icon: Icons.verified_outlined,
              accentColor: const Color(0xFFD9487D),
              child: Column(
                children: [
                  ...EmployeeDocumentType.values.map(
                    (type) => Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: DocumentUploadTile(
                        label: type.label,
                        document: _documents[type],
                        errorText: _documentErrors[type],
                        onCamera: () => _pickDocument(
                          type,
                          () => _pickerService.pickFromCamera(type),
                        ),
                        onGallery: () => _pickDocument(
                          type,
                          () => _pickerService.pickFromGallery(type),
                        ),
                        onFiles: () => _pickDocument(
                          type,
                          () => _pickerService.pickFromFiles(type),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            AppPrimaryButton(
              label: 'Confirm & Submit Form',
              icon: Icons.send_rounded,
              onPressed: _submit,
              isBusy: _isSubmitting,
            ),
            const SizedBox(height: 16),
            Text(
              'Secure encrypted submission to Central DSS Node',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.hintColor,
                letterSpacing: 0,
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        margin: const EdgeInsets.only(bottom: 14, top: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.08 : 0.04),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: color.withValues(alpha: isDark ? 0.15 : 0.08),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 8),
            Text(
              title,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.w900,
                fontSize: 11,
                letterSpacing: 0,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
      composing: TextRange.empty,
    );
  }
}
