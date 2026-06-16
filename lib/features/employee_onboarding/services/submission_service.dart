import 'dart:io';

import '../models/employee_form_data.dart';
import 'email_service.dart';
import 'pdf_service.dart';

class SubmissionService {
  SubmissionService({
    EmployeePdfService? pdfService,
    EmployeeEmailService? emailService,
  }) : _pdfService = pdfService ?? EmployeePdfService(),
       _emailService = emailService ?? EmployeeEmailService();

  final EmployeePdfService _pdfService;
  final EmployeeEmailService _emailService;

  Future<File> submit(EmployeeFormData data) async {
    final summaryPdf = await _pdfService.createSummaryPdf(data);
    await _emailService.sendSubmission(data: data, summaryPdf: summaryPdf);
    return summaryPdf;
  }
}
