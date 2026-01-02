import 'package:flutter/material.dart';

import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../patients/data/models/patient_model.dart';
import '../../../patients/data/repositories/patient_repository.dart';
import '../../data/models/appointment_model.dart';
import '../../data/repositories/appointment_repository.dart';
import 'package:intl/intl.dart';

class AddAppointmentDialog extends StatefulWidget {
  final DateTime selectedDate;
  const AddAppointmentDialog({super.key, required this.selectedDate});

  @override
  State<AddAppointmentDialog> createState() => _AddAppointmentDialogState();
}

class _AddAppointmentDialogState extends State<AddAppointmentDialog> {
  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();

  List<PatientModel> _patients = [];
  String? _selectedPatientId;
  TimeOfDay _selectedTime = TimeOfDay(hour: 9, minute: 0);
  bool _isLoading = false;
  bool _isLoadingPatients = true;

  @override
  void initState() {
    super.initState();
    _fetchPatients();
  }

  Future<void> _fetchPatients() async {
    try {
      final list = await patientRepository.getPatients();
      if (mounted) {
        setState(() {
          _patients = list;
          _isLoadingPatients = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingPatients = false);
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate() && _selectedPatientId != null) {
      setState(() => _isLoading = true);
      try {
        final dateTime = DateTime(
          widget.selectedDate.year,
          widget.selectedDate.month,
          widget.selectedDate.day,
          _selectedTime.hour,
          _selectedTime.minute,
        );

        final newAppointment = AppointmentModel(
          id: '',
          patientId: _selectedPatientId!,
          doctorId: '1', // Hardcoded for now (Dr. House)
          time: dateTime,
          reason: _reasonController.text.isEmpty
              ? 'Checkup'
              : _reasonController.text,
          status: AppointmentStatus.scheduled,
        );

        await appointmentRepository.createAppointment(newAppointment);

        if (mounted) Navigator.of(context).pop(true);
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to book: $e')));
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    } else if (_selectedPatientId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Please select a patient')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Book Appointment', style: AppTypography.h3),
              SizedBox(height: 4),
              Text(
                DateFormat('MMM d, yyyy').format(widget.selectedDate),
                style: AppTypography.bodySmall,
              ),
              SizedBox(height: 24),

              // Patient Dropdown
              _isLoadingPatients
                  ? CircularProgressIndicator()
                  : DropdownButtonFormField<String>(
                      initialValue: _selectedPatientId,
                      decoration: InputDecoration(
                        labelText: 'Select Patient',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                      items: _patients
                          .map(
                            (p) => DropdownMenuItem(
                              value: p.id,
                              child: Text(
                                p.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedPatientId = v),
                    ),
              SizedBox(height: 16),

              // Time Picker
              InkWell(
                onTap: _selectTime,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: 'Time',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    suffixIcon: Icon(Icons.access_time),
                  ),
                  child: Text(
                    _selectedTime.format(context),
                    style: AppTypography.bodyMedium,
                  ),
                ),
              ),
              SizedBox(height: 16),

              CustomTextField(
                label: 'Reason',
                hint: 'General Checkup',
                controller: _reasonController,
                prefixIcon: Icons.edit_note,
              ),
              SizedBox(height: 24),

              CustomButton(
                text: 'Schedule',
                isLoading: _isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
