import 'dart:io';

import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

import '../../../core/config/app_config.dart';
import '../models/employee_form_data.dart';

class EmployeeEmailService {
  Future<void> sendSubmission({
    required EmployeeFormData data,
    required File summaryPdf,
  }) async {
    if (!AppConfig.hasSmtpConfiguration) {
      throw StateError(
        'SMTP settings must be configured in AppConfig before sending email',
      );
    }

    final smtpServer = SmtpServer(
      AppConfig.smtpHost,
      port: AppConfig.smtpPort,
      username: AppConfig.smtpUsername,
      password: AppConfig.smtpPassword,
      ssl: AppConfig.smtpUseSsl,
    );

    final message = Message()
      ..from = Address(AppConfig.smtpUsername, AppConfig.companyName)
      ..recipients.add(AppConfig.companyEmail)
      ..subject = data.emailSubject
      ..text = data.buildEmailBody();

    message.attachments.add(FileAttachment(summaryPdf));
    for (final document in data.documents.values) {
      message.attachments.add(FileAttachment(File(document.filePath)));
    }

    await send(message, smtpServer);
  }
}
