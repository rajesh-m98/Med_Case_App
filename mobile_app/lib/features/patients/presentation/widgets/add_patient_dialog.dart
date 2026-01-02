import 'package:flutter/material.dart';

import '../../../../core/constants/app_typography.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../data/models/patient_model.dart';
import '../../data/repositories/patient_repository.dart';

class AddPatientDialog extends StatefulWidget {
  final PatientModel? patient;
  const AddPatientDialog({super.key, this.patient});

  @override
  State<AddPatientDialog> createState() => _AddPatientDialogState();
}

class _AddPatientDialogState extends State<AddPatientDialog> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedGender = 'Male';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.patient != null) {
      _nameController.text = widget.patient!.name;
      _ageController.text = widget.patient!.age.toString();
      _phoneController.text = widget.patient!.phone;
      _selectedGender = widget.patient!.gender;
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      try {
        final patientData = PatientModel(
          id: widget.patient?.id ?? '', // ID ignored on create, used on update
          name: _nameController.text,
          age: int.parse(_ageController.text),
          gender: _selectedGender,
          phone: _phoneController.text,
          bloodGroup: widget.patient?.bloodGroup ?? 'Unknown',
          allergies: widget.patient?.allergies ?? [],
          lastVisit: DateTime.now(),
        );

        if (widget.patient != null) {
          await patientRepository.updatePatient(patientData);
        } else {
          await patientRepository.createPatient(patientData);
        }

        if (mounted) {
          Navigator.of(context).pop(true); // Return true to trigger refresh
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Patient Added Successfully'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to add: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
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
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.patient != null ? 'Edit Patient' : 'Add New Patient',
                  style: AppTypography.h3,
                ),
                SizedBox(height: 24),
                CustomTextField(
                  label: 'Full Name',
                  hint: 'John Doe',
                  controller: _nameController,
                  prefixIcon: Icons.person,
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: 'Age',
                        hint: '30',
                        controller: _ageController,
                        prefixIcon: Icons.calendar_today,
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedGender,
                        decoration: InputDecoration(
                          labelText: 'Gender',
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 0,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        isExpanded: true,
                        items: ['Male', 'Female', 'Other']
                            .map(
                              (g) => DropdownMenuItem(value: g, child: Text(g)),
                            )
                            .toList(),
                        onChanged: (v) => setState(() => _selectedGender = v!),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                CustomTextField(
                  label: 'Phone',
                  hint: '9876543210',
                  controller: _phoneController,
                  prefixIcon: Icons.phone,
                ),
                SizedBox(height: 24),
                CustomButton(
                  text: widget.patient != null
                      ? 'Update Patient'
                      : 'Create Patient',
                  isLoading: _isLoading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
