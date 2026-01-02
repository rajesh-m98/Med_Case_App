import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_typography.dart';
import '../appointments/data/models/appointment_model.dart';
import '../appointments/data/repositories/appointment_repository.dart';
import '../patients/data/models/patient_model.dart';
import '../patients/data/repositories/patient_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isLoading = true;
  List<AppointmentModel> _todayAppointments = [];
  Map<String, PatientModel> _patientMap = {};
  int _totalPatientsCount = 0;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  Future<void> _loadDashboardData() async {
    try {
      // Fetch all required data in parallel
      final results = await Future.wait([
        appointmentRepository.getAppointments(),
        patientRepository.getPatients(),
      ]);

      final allAppointments = results[0] as List<AppointmentModel>;
      final allPatients = results[1] as List<PatientModel>;

      // Filter for Today
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final todays = allAppointments.where((appt) {
        final apptDate = DateTime(
          appt.time.year,
          appt.time.month,
          appt.time.day,
        );
        return apptDate.isAtSameMomentAs(today);
      }).toList();

      // Create Patient Map for quick lookup
      final pMap = {for (var p in allPatients) p.id: p};

      if (mounted) {
        setState(() {
          _todayAppointments = todays;
          _patientMap = pMap;
          _totalPatientsCount = allPatients.length;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Dashboard Load Error: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showPatientDetails(String patientId) {
    final patient = _patientMap[patientId];
    if (patient == null) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.primaryLight,
              child: Text(
                patient.name[0],
                style: TextStyle(color: AppColors.primary),
              ),
            ),
            SizedBox(width: 12),
            Expanded(child: Text(patient.name, style: AppTypography.h3)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow(Icons.cake, 'Age', '${patient.age}'),
            _detailRow(Icons.people, 'Gender', patient.gender),
            _detailRow(Icons.phone, 'Phone', patient.phone),
            _detailRow(Icons.bloodtype, 'Blood Group', patient.bloodGroup),
            SizedBox(height: 8),
            Text(
              'Allergies:',
              style: AppTypography.bodySmall.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            if (patient.allergies.isEmpty)
              Text('None', style: AppTypography.bodyMedium)
            else
              Wrap(
                spacing: 8,
                children: patient.allergies
                    .map((a) => Chip(label: Text(a)))
                    .toList(),
              ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text('Close')),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textHint),
          SizedBox(width: 8),
          Text(
            '$label: ',
            style: AppTypography.bodySmall.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(child: Text(value, style: AppTypography.bodyMedium)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: EdgeInsets.all(AppDimensions.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    SizedBox(height: 24.h),
                    _buildStatsCards(),
                    SizedBox(height: 24.h),
                    Text('Today\'s Appointments', style: AppTypography.h3),
                    SizedBox(height: 16.h),
                    _buildAppointmentsTable(),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Welcome back,', style: AppTypography.bodyMedium),
            Text('Dr. House', style: AppTypography.h2),
          ],
        ),
        CircleAvatar(
          radius: 24.r,
          backgroundImage: const NetworkImage(
            'https://i.pravatar.cc/150?img=11',
          ),
        ),
      ],
    );
  }

  Widget _buildStatsCards() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Scheduled',
            '${_todayAppointments.length}',
            Icons.calendar_today,
            AppColors.primary,
            () => context.push('/appointments'),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: _buildStatCard(
            'Patients',
            '$_totalPatientsCount',
            Icons.people,
            AppColors.accent,
            () => context.push('/patients'),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28.r),
            SizedBox(height: 16.h),
            Text(
              value,
              style: AppTypography.h1.copyWith(
                color: Colors.white,
                fontSize: 32.sp,
              ),
            ),
            Text(
              title,
              style: AppTypography.bodySmall.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppointmentsTable() {
    if (_todayAppointments.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Text(
            'No appointments today',
            style: AppTypography.bodySmall.copyWith(color: AppColors.textHint),
          ),
        ),
      );
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        width: double.infinity,
        child: DataTable(
          columnSpacing: 20,
          headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
          columns: const [
            DataColumn(label: Text('Time')),
            DataColumn(label: Text('Patient')),
            DataColumn(label: Text('Reason')),
          ],
          rows: _todayAppointments.map((appt) {
            final patientName = _patientMap[appt.patientId]?.name ?? 'Unknown';
            return DataRow(
              cells: [
                DataCell(
                  Text(
                    DateFormat('jm').format(appt.time),
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                DataCell(
                  InkWell(
                    onTap: () => _showPatientDetails(appt.patientId),
                    child: Text(
                      patientName,
                      style: TextStyle(
                        color: AppColors.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                DataCell(Text(appt.reason, overflow: TextOverflow.ellipsis)),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
