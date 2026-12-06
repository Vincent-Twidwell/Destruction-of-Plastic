import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class SavedCard extends StatelessWidget {
  const SavedCard({
    super.key,
    required this.studentName,
    required this.studentId,
    required this.onTap,
  });

  final String studentName;
  final String studentId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.black,
      child: InkWell(
        key: const Key('savedCard'),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Icon(
                  Icons.credit_card,
                  color: AppTheme.hendrixOrange,
                  size: 18,
                ),
              ),
              const SizedBox(height: 8),
              Text(studentName, style: const TextStyle(color: Colors.white)),
              Text(
                'Student ID: $studentId',
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
