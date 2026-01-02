import 'package:flutter/material.dart';

enum AppointmentStatus { scheduled, completed, cancelled }

class AppointmentModel {
  final String id;
  final String patientId;
  final String doctorId;
  final DateTime time;
  final String reason;
  final AppointmentStatus status;

  AppointmentModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    required this.time,
    required this.reason,
    required this.status,
  });

  // Factory for JSON
  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    return AppointmentModel(
      id: json['id'].toString(),
      patientId: json['patientId'].toString(),
      doctorId: json['doctorId'].toString(),
      time: DateTime.parse(json['date']), // Backend uses 'date'
      reason:
          json['reason'] ??
          'Checkup', // Backend might not have reason yet, add default
      status: AppointmentStatus.values.firstWhere(
        (e) => e.toString() == 'AppointmentStatus.${json['status']}',
        orElse: () => AppointmentStatus.scheduled,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'patientId': patientId,
      'doctorId': doctorId,
      'date': time.toIso8601String(),
      'status': status.name, // Uses get name (e.g. 'scheduled')
      'reason': reason,
    };
  }

  Color get statusColor {
    switch (status) {
      case AppointmentStatus.scheduled:
        return Colors.blue;
      case AppointmentStatus.completed:
        return Colors.green;
      case AppointmentStatus.cancelled:
        return Colors.red;
    }
  }
}
