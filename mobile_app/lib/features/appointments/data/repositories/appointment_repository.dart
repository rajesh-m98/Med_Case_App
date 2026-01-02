import '../../../../core/services/api_service.dart';
import '../models/appointment_model.dart';

class AppointmentRepository {
  Future<List<AppointmentModel>> getAppointments() async {
    try {
      final data = await apiService.get('/appointments');
      return (data as List).map((e) => AppointmentModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to load appointments: $e');
    }
  }

  Future<AppointmentModel> createAppointment(
    AppointmentModel appointment,
  ) async {
    try {
      final data = await apiService.post(
        '/appointments',
        data: appointment.toJson(),
      );
      return AppointmentModel.fromJson(data);
    } catch (e) {
      throw Exception('Failed to schedule appointment: $e');
    }
  }

  Future<void> deleteAppointment(String id) async {
    try {
      await apiService.delete('/appointments/$id');
    } catch (e) {
      throw Exception('Failed to delete appointment: $e');
    }
  }
}

final appointmentRepository = AppointmentRepository();
