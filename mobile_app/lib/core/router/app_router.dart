import '../../features/home/home_screen.dart';
import '../../features/appointments/presentation/screens/appointment_scheduler_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/patients/presentation/screens/patient_list_screen.dart';
import '../../features/prescriptions/presentation/screens/prescription_writer_screen.dart';
import 'package:go_router/go_router.dart';
import '../services/storage_service.dart';

class AppRouter {
  static const String home = '/';
  static const String login = '/login';
  static const String patients = '/patients';
  static const String appointments = '/appointments';
  static const String prescriptions = '/prescriptions';

  static final GoRouter router = GoRouter(
    initialLocation: login,
    redirect: (context, state) async {
      final hasToken = await storageService.hasToken();
      final isLoggingIn = state.uri.toString() == login;

      if (!hasToken) return isLoggingIn ? null : login;
      if (isLoggingIn) return home;
      return null;
    },
    routes: [
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: patients,
        name: 'patients',
        builder: (context, state) => const PatientListScreen(),
      ),
      GoRoute(
        path: appointments,
        name: 'appointments',
        builder: (context, state) => const AppointmentSchedulerScreen(),
      ),
      GoRoute(
        path: prescriptions,
        name: 'prescriptions',
        builder: (context, state) => const PrescriptionWriterScreen(),
      ),
    ],
  );
}
