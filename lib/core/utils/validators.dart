class Validators {
  static String? requiredField(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required.';
    }
    return null;
  }

  static String? mobileNumber(String? value) {
    final input = value?.trim() ?? '';
    if (input.isEmpty) {
      return 'Mobile number is required.';
    }
    final regex = RegExp(r'^[6-9][0-9]{9}$');
    if (!regex.hasMatch(input)) {
      return 'Enter a valid 10-digit Indian mobile number.';
    }
    return null;
  }

  static String? aadhaarNumber(String? value) {
    final input = value?.replaceAll(' ', '') ?? '';
    if (input.isEmpty) {
      return 'Aadhaar number is required.';
    }
    if (!RegExp(r'^[0-9]{12}$').hasMatch(input)) {
      return 'Aadhaar number must contain 12 digits.';
    }
    if (!_isValidVerhoeff(input)) {
      return 'Enter a valid Aadhaar number.';
    }
    return null;
  }

  static String? panNumber(String? value) {
    final input = value?.trim().toUpperCase() ?? '';
    if (input.isEmpty) {
      return 'PAN number is required.';
    }
    if (!RegExp(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$').hasMatch(input)) {
      return 'Enter a valid PAN number.';
    }
    return null;
  }

  static String? ifscCode(String? value) {
    final input = value?.trim().toUpperCase() ?? '';
    if (input.isEmpty) {
      return 'IFSC code is required.';
    }
    if (!RegExp(r'^[A-Z]{4}0[A-Z0-9]{6}$').hasMatch(input)) {
      return 'Enter a valid IFSC code.';
    }
    return null;
  }

  static String? fileSize(int sizeBytes, {int maxMb = 5}) {
    final maxBytes = maxMb * 1024 * 1024;
    if (sizeBytes > maxBytes) {
      return 'File must be less than or equal to $maxMb MB.';
    }
    return null;
  }

  static bool _isValidVerhoeff(String value) {
    const d = [
      [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
      [1, 2, 3, 4, 0, 6, 7, 8, 9, 5],
      [2, 3, 4, 0, 1, 7, 8, 9, 5, 6],
      [3, 4, 0, 1, 2, 8, 9, 5, 6, 7],
      [4, 0, 1, 2, 3, 9, 5, 6, 7, 8],
      [5, 9, 8, 7, 6, 0, 4, 3, 2, 1],
      [6, 5, 9, 8, 7, 1, 0, 4, 3, 2],
      [7, 6, 5, 9, 8, 2, 1, 0, 4, 3],
      [8, 7, 6, 5, 9, 3, 2, 1, 0, 4],
      [9, 8, 7, 6, 5, 4, 3, 2, 1, 0],
    ];

    const p = [
      [0, 1, 2, 3, 4, 5, 6, 7, 8, 9],
      [1, 5, 7, 6, 2, 8, 3, 0, 9, 4],
      [5, 8, 0, 3, 7, 9, 6, 1, 4, 2],
      [8, 9, 1, 6, 0, 4, 3, 5, 2, 7],
      [9, 4, 5, 3, 1, 2, 6, 8, 7, 0],
      [4, 2, 8, 6, 5, 7, 3, 9, 0, 1],
      [2, 7, 9, 3, 8, 0, 6, 4, 1, 5],
      [7, 0, 4, 6, 9, 1, 3, 2, 5, 8],
    ];

    var c = 0;
    final digits = value.split('').reversed.map(int.parse).toList();
    for (var i = 0; i < digits.length; i++) {
      c = d[c][p[i % 8][digits[i]]];
    }
    return c == 0;
  }
}
