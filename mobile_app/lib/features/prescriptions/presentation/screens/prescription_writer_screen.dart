import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';

class PrescriptionWriterScreen extends StatelessWidget {
  const PrescriptionWriterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Write Prescription',
          style: AppTypography.h2.copyWith(color: AppColors.surface),
        ),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.surface),
      ),
      body: Center(child: Text('Prescription Form Goes Here')),
    );
  }
}
