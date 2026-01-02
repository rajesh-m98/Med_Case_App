import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_typography.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';
import '../../data/models/appointment_model.dart';
import '../../data/repositories/appointment_repository.dart';
import '../widgets/add_appointment_dialog.dart';

class AppointmentSchedulerScreen extends StatefulWidget {
  const AppointmentSchedulerScreen({super.key});

  @override
  State<AppointmentSchedulerScreen> createState() =>
      _AppointmentSchedulerScreenState();
}

class _AppointmentSchedulerScreenState
    extends State<AppointmentSchedulerScreen> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, List<AppointmentModel>> _appointments = {};
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _fetchAppointments();
  }

  Future<void> _fetchAppointments() async {
    setState(() => _isLoading = true);
    try {
      final list = await appointmentRepository.getAppointments();

      // Group by Date for TableCalendar
      final grouped = <DateTime, List<AppointmentModel>>{};
      for (var appt in list) {
        final date = DateTime(appt.time.year, appt.time.month, appt.time.day);
        if (grouped[date] == null) grouped[date] = [];
        grouped[date]!.add(appt);
      }

      if (mounted) {
        setState(() {
          _appointments = grouped;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<AppointmentModel> _getEventsForDay(DateTime day) {
    // Return appointments for this day (ignoring time)
    final date = DateTime(day.year, day.month, day.day);
    return _appointments[date] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    final selectedAppointments = _getEventsForDay(_selectedDay!);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Schedule',
          style: AppTypography.h2.copyWith(color: AppColors.surface),
        ),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: AppColors.surface),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: _fetchAppointments),
        ],
      ),
      body: Column(
        children: [
          _buildCalendar(),
          const Divider(),
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _buildAppointmentList(selectedAppointments),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddAppointmentDialog,
        backgroundColor: AppColors.primary,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCalendar() {
    return TableCalendar<AppointmentModel>(
      firstDay: DateTime.utc(2020, 10, 16),
      lastDay: DateTime.utc(2030, 3, 14),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
      },
      eventLoader: _getEventsForDay,
      calendarStyle: CalendarStyle(
        todayDecoration: BoxDecoration(
          color: AppColors.primaryLight,
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        markerDecoration: BoxDecoration(
          color: AppColors.accent,
          shape: BoxShape.circle,
        ),
      ),
      headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
    );
  }

  Widget _buildAppointmentList(List<AppointmentModel> appointments) {
    if (appointments.isEmpty) {
      return Center(
        child: Text(
          'No appointments for ${DateFormat('MMM d').format(_selectedDay!)}',
          style: AppTypography.bodyMedium.copyWith(color: AppColors.textHint),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(8.r),
      itemCount: appointments.length,
      itemBuilder: (context, index) {
        final appt = appointments[index];
        return Card(
          margin: EdgeInsets.symmetric(vertical: 4.r, horizontal: 8.r),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: appt.statusColor.withValues(alpha: 0.2),
              child: Icon(Icons.person, color: appt.statusColor),
            ),
            title: Text('Patient #${appt.patientId}'), // Ideally fetch Name
            subtitle: Text(
              '${DateFormat('jm').format(appt.time)} - ${appt.reason}',
            ),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteAppointment(appt.id),
            ),
          ),
        );
      },
    );
  }

  void _deleteAppointment(String id) async {
    try {
      await appointmentRepository.deleteAppointment(id);
      _fetchAppointments();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Delete failed')));
    }
  }

  void _showAddAppointmentDialog() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AddAppointmentDialog(
        selectedDate: _focusedDay,
      ), // Use focused day or selected day
    );
    if (result == true) {
      _fetchAppointments();
    }
  }
}
