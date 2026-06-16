enum EmployeeDocumentType {
  employeePhotograph,
  aadhaarFront,
  aadhaarBack,
  panCard,
  bankDocument,
  signature,
}

extension EmployeeDocumentTypeLabel on EmployeeDocumentType {
  String get label {
    switch (this) {
      case EmployeeDocumentType.employeePhotograph:
        return 'Employee Photograph';
      case EmployeeDocumentType.aadhaarFront:
        return 'Aadhaar Front';
      case EmployeeDocumentType.aadhaarBack:
        return 'Aadhaar Back';
      case EmployeeDocumentType.panCard:
        return 'PAN Card';
      case EmployeeDocumentType.bankDocument:
        return 'Bank Passbook / Cancelled Cheque';
      case EmployeeDocumentType.signature:
        return 'Employee Signature';
    }
  }
}

class PickedDocument {
  const PickedDocument({
    required this.type,
    required this.filePath,
    required this.fileName,
    required this.sizeBytes,
    required this.isImage,
    required this.compressed,
  });

  final EmployeeDocumentType type;
  final String filePath;
  final String fileName;
  final int sizeBytes;
  final bool isImage;
  final bool compressed;

  String get sizeLabel {
    if (sizeBytes >= 1024 * 1024) {
      return '${(sizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    if (sizeBytes >= 1024) {
      return '${(sizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    return '$sizeBytes B';
  }

  String get displayName => fileName;
}
