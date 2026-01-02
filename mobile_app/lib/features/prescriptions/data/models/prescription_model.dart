class MedicineModel {
  final String id;
  final String name;
  final String dosage; // e.g., 500mg
  final String type; // Tablet, Syrup, Injection

  MedicineModel({
    required this.id,
    required this.name,
    required this.dosage,
    required this.type,
  });
}

class PrescriptionItem {
  final MedicineModel medicine;
  final bool morning;
  final bool afternoon;
  final bool night;
  final int days;
  final String instruction; // e.g., After food

  PrescriptionItem({
    required this.medicine,
    this.morning = false,
    this.afternoon = false,
    this.night = false,
    required this.days,
    required this.instruction,
  });
}

class PrescriptionModel {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime date;
  final List<PrescriptionItem> items;
  final String? notes;

  PrescriptionModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.date,
    required this.items,
    this.notes,
  });
}
