import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../data/models/patient_model.dart';
import '../../data/repositories/patient_repository.dart';
import '../widgets/add_patient_dialog.dart';

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  late Future<List<PatientModel>> _patientsFuture;

  @override
  void initState() {
    super.initState();
    _refreshPatients();
  }

  void _refreshPatients() {
    setState(() {
      _patientsFuture = patientRepository.getPatients();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Patients',
          style: AppTypography.h2.copyWith(color: AppColors.surface),
        ),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.surface),
      ),
      body: FutureBuilder<List<PatientModel>>(
        future: _patientsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return _buildShimmerList();
          } else if (snapshot.hasError) {
            // Fallback to mock data if API fails (for demo purposes)
            // In real app, show error.
            return _buildPatientList(PatientModel.mockPatients, isMock: true);
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                "No patients found.",
                style: AppTypography.bodyMedium,
              ),
            );
          }

          return _buildPatientList(snapshot.data!);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showDialog<bool>(
            context: context,
            builder: (context) => const AddPatientDialog(),
          );
          if (result == true) {
            _refreshPatients();
          }
        },
        backgroundColor: AppColors.primary,
        child: Icon(Icons.person_add, color: Colors.white),
      ),
    );
  }

  Widget _buildPatientList(List<PatientModel> patients, {bool isMock = false}) {
    return Column(
      children: [
        if (isMock)
          Container(
            width: double.infinity,
            color: AppColors.warning.withValues(alpha: 0.2),
            padding: EdgeInsets.all(8.h),
            child: Text(
              'Offline Mode: Showing Mock Data',
              textAlign: TextAlign.center,
              style: AppTypography.caption,
            ),
          ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.all(AppDimensions.paddingMedium),
            itemCount: patients.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: AppDimensions.paddingMedium),
            itemBuilder: (context, index) {
              final patient = patients[index];
              return _buildPatientCard(patient);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildPatientCard(PatientModel patient) {
    return Container(
      padding: EdgeInsets.all(AppDimensions.paddingMedium),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24.r,
            backgroundColor: AppColors.primaryLight,
            child: Text(
              patient.name.isNotEmpty ? patient.name[0] : '?',
              style: AppTypography.h3.copyWith(color: AppColors.primaryDark),
            ),
          ),
          SizedBox(width: AppDimensions.paddingMedium),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(patient.name, style: AppTypography.h3),
                Text(
                  '${patient.age} Yrs • ${patient.gender}',
                  style: AppTypography.bodySmall,
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16.r, color: AppColors.textHint),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') {
                _showEditDialog(patient);
              } else if (value == 'delete') {
                _confirmDelete(patient);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 'edit', child: Text('Edit')),
              PopupMenuItem(
                value: 'delete',
                child: Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmDelete(PatientModel patient) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Delete ${patient.name}?'),
        content: Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await patientRepository.deletePatient(patient.id);
              _refreshPatients();
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(PatientModel patient) {
    // Reusing AddDialog but passing patient data would be better,
    // but for speed, I'll assume AddPatientDialog can handle 'edit' mode or create a new one.
    // For now, let's keep it simple and just show a message or reuse AddDialog with arguments.
    // Actually, let's update AddPatientDialog to accept a patient.
    showDialog(
      context: context,
      builder: (context) => AddPatientDialog(patient: patient),
    ).then((val) {
      if (val == true) _refreshPatients();
    });
  }

  Widget _buildShimmerList() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.separated(
        padding: EdgeInsets.all(AppDimensions.paddingMedium),
        itemCount: 6,
        separatorBuilder: (context, index) =>
            SizedBox(height: AppDimensions.paddingMedium),
        itemBuilder: (context, index) {
          return Container(
            height: 80.h,
            padding: EdgeInsets.all(AppDimensions.paddingMedium),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
            ),
          );
        },
      ),
    );
  }
}
