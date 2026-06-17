import 'package:flutter/material.dart';

import '../../core/config/app_config.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Contact Support')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _ContactCard(
            icon: Icons.email_rounded,
            color: const Color(0xFF2979FF),
            title: 'HR Email',
            subtitle: 'Primary submission address',
            value: AppConfig.companyEmail,
          ),
          const SizedBox(height: 14),
          _ContactCard(
            icon: Icons.alternate_email_rounded,
            color: const Color(0xFF7C4DFF),
            title: 'Support Email',
            subtitle: 'For technical issues',
            value: AppConfig.supportEmail,
          ),
          const SizedBox(height: 14),
          _ContactCard(
            icon: Icons.phone_rounded,
            color: const Color(0xFF00BFA6),
            title: 'Call and WhatsApp Support',
            subtitle: 'Available during business hours',
            value: AppConfig.supportPhone,
          ),
          const SizedBox(height: 14),
          _ContactCard(
            icon: Icons.location_on_rounded,
            color: const Color(0xFFFF6D00),
            title: 'Office Address',
            subtitle: 'Head office location',
            value: AppConfig.officeAddress,
          ),

        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SelectableText(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
