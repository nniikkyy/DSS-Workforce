import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../core/config/app_config.dart';
import '../../../core/models/picked_document.dart';
import '../models/employee_form_data.dart';

class EmployeePdfService {
  Future<File> createSummaryPdf(EmployeeFormData data) async {
    final pdf = pw.Document();
    final tempDir = await getTemporaryDirectory();
    final fileName =
        'employee_summary_${DateTime.now().millisecondsSinceEpoch}.pdf';
    final output = File(p.join(tempDir.path, fileName));

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        header: (context) => _buildHeader(),
        footer: (context) => _buildFooter(context),
        build: (context) => [
          _buildSection('Personal Details', [
            _row(
              'Employee Code',
              data.employeeCode.isEmpty ? '-' : data.employeeCode,
            ),
            _row('Date of Joining', data.dateOfJoining),
            _row('Designation', data.designation),
            _row('Employee Full Name', data.employeeFullName),
            _row('Father\'s Name', data.fathersName),
            _row('Mother\'s Name', data.mothersName),
            _row('Marital Status', data.maritalStatus),
            _row(
              'Husband/Wife Name',
              data.husbandWifeName.isEmpty ? '-' : data.husbandWifeName,
            ),
            _row('Date of Birth', data.dateOfBirth),
            _row('Gender', data.gender),
            _row('Blood Group', data.bloodGroup),
            _row('Mobile Number', data.mobileNumber),
            _row('Emergency Contact Number', data.emergencyContactNumber),
          ]),
          _buildSection('Identification Details', [
            _row('Aadhaar Number', data.aadhaarNumber),
            _row('PAN Number', data.panNumber),
            _row('UAN Number', data.uanNumber),
            _row('ESIC Number', data.esicNumber),
          ]),
          _buildSection('Bank Details', [
            _row('Account Holder Name', data.accountHolderName),
            _row('Bank Name', data.bankName),
            _row('Account Number', data.accountNumber),
            _row('IFSC Code', data.ifscCode),
            _row('Branch Name', data.branchName),
          ]),
          _buildSection('Address Details', [
            _row('Present Address', data.presentAddress),
            _row('Permanent Address', data.permanentAddress),
          ]),
          _buildSection(
            'Submitted Documents',
            data.documents.values
                .map((document) => _row(document.type.label, document.fileName))
                .toList(),
          ),
        ],
      ),
    );

    await output.writeAsBytes(await pdf.save(), flush: true);
    return output;
  }

  pw.Widget _buildHeader() {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 14),
      decoration: pw.BoxDecoration(
        border: pw.Border(
          bottom: pw.BorderSide(color: PdfColors.blueGrey300, width: 0.8),
        ),
      ),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                AppConfig.companyName,
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 2),
              pw.Text(
                'Employee Onboarding Summary',
                style: pw.TextStyle(fontSize: 12),
              ),
            ],
          ),
          pw.Text(
            DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now()),
            style: pw.TextStyle(fontSize: 10),
          ),
        ],
      ),
    );
  }

  pw.Widget _buildFooter(pw.Context context) {
    return pw.Align(
      alignment: pw.Alignment.centerRight,
      child: pw.Text(
        'Page ${context.pageNumber} of ${context.pagesCount}',
        style: pw.TextStyle(fontSize: 10),
      ),
    );
  }

  pw.Widget _buildSection(String title, List<pw.TableRow> rows) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 16),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Container(
            width: double.infinity,
            padding: const pw.EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: pw.BoxDecoration(color: PdfColors.blueGrey900),
            child: pw.Text(
              title,
              style: pw.TextStyle(
                color: PdfColors.white,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Table(
            border: pw.TableBorder.all(
              color: PdfColors.blueGrey100,
              width: 0.8,
            ),
            columnWidths: const {
              0: pw.FixedColumnWidth(150),
              1: pw.FlexColumnWidth(),
            },
            children: rows,
          ),
        ],
      ),
    );
  }

  pw.TableRow _row(String label, String value) {
    return pw.TableRow(
      children: [
        pw.Padding(
          padding: const pw.EdgeInsets.all(10),
          child: pw.Text(
            label,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(10),
          child: pw.Text(value.isEmpty ? '-' : value),
        ),
      ],
    );
  }
}
