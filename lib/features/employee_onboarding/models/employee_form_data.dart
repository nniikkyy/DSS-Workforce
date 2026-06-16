import '../../../core/models/picked_document.dart';

class EmployeeFormData {
  const EmployeeFormData({
    required this.employeeCode,
    required this.dateOfJoining,
    required this.designation,
    required this.employeeFullName,
    required this.fathersName,
    required this.mothersName,
    required this.maritalStatus,
    required this.husbandWifeName,
    required this.dateOfBirth,
    required this.gender,
    required this.bloodGroup,
    required this.mobileNumber,
    required this.emergencyContactNumber,
    required this.aadhaarNumber,
    required this.panNumber,
    required this.uanNumber,
    required this.esicNumber,
    required this.accountHolderName,
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.branchName,
    required this.presentAddress,
    required this.permanentAddress,
    required this.documents,
  });

  final String employeeCode;
  final String dateOfJoining;
  final String designation;
  final String employeeFullName;
  final String fathersName;
  final String mothersName;
  final String maritalStatus;
  final String husbandWifeName;
  final String dateOfBirth;
  final String gender;
  final String bloodGroup;
  final String mobileNumber;
  final String emergencyContactNumber;
  final String aadhaarNumber;
  final String panNumber;
  final String uanNumber;
  final String esicNumber;
  final String accountHolderName;
  final String bankName;
  final String accountNumber;
  final String ifscCode;
  final String branchName;
  final String presentAddress;
  final String permanentAddress;
  final Map<EmployeeDocumentType, PickedDocument> documents;

  String get emailSubject => 'Employee Submission - $employeeFullName';

  String buildEmailBody() {
    return [
      'Employee Name: $employeeFullName',
      'Father Name: $fathersName',
      'Mother Name: $mothersName',
      'Designation: $designation',
      'Date Of Joining: $dateOfJoining',
      'Mobile Number: $mobileNumber',
      'Emergency Contact: $emergencyContactNumber',
      'Date Of Birth: $dateOfBirth',
      'Marital Status: $maritalStatus',
      'Aadhaar Number: $aadhaarNumber',
      'PAN Number: $panNumber',
      'UAN Number: $uanNumber',
      'ESIC Number: $esicNumber',
      'Bank Name: $bankName',
      'Account Number: $accountNumber',
      'IFSC Code: $ifscCode',
      'Present Address: $presentAddress',
      'Permanent Address: $permanentAddress',
    ].join('\n');
  }
}
