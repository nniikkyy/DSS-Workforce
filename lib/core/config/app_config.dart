class AppConfig {
  static const String appName = 'DSS Workforce';
  static const String companyName = 'DSS Workforce';
  static const String appVersion = '2.0.0+1';
  static const String companyEmail = 'dssnextgen@gmail.com';
  static const String supportEmail = 'nikhilbhadana045@gmail.com';
  static const String supportPhone = '+91 8527877273';
  static const String officeAddress = 'E-146, 1st Cross St, Block E, Alpha I, Greater Noida, Uttar Pradesh 201310';

  static const String loginEmail = 'nikhilbhadana045@gmail.com';
  static const String loginPassword = 'Dss@8527877273';

  static const String smtpHost = '';
  static const int smtpPort = 587;
  static const String smtpUsername = '';
  static const String smtpPassword = '';
  static const bool smtpUseSsl = false;
  static const int maxUploadBytes = 5 * 1024 * 1024;

  static bool get hasSmtpConfiguration {
    return smtpHost.isNotEmpty &&
        smtpUsername.isNotEmpty &&
        smtpPassword.isNotEmpty;
  }
}
