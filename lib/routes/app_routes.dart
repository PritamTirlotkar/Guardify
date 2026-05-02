import 'package:flutter/material.dart';
import '../features/admin/screens/add_guard_screen.dart';
import '../features/admin/screens/admin_screen.dart';
import '../features/admin/screens/create_notice_screen.dart';
import '../features/guard/screens/guard_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/resident/screens/resident_screen.dart';
import '../features/admin/screens/add_resident_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String admin = '/admin';
  static const String guard = '/guard';
  static const String resident = '/resident';
  static const String addResident = '/add-resident';
  static const String addGuard = '/addGuard';
  static const String createNotice = '/createNotice';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case admin:
        return MaterialPageRoute(builder: (_) => const AdminScreen());

      case guard:
        return MaterialPageRoute(builder: (_) => const GuardScreen());

      case resident:
        return MaterialPageRoute(builder: (_) => const ResidentScreen());

      case addResident:
        return MaterialPageRoute(
          builder: (_) => const AddResidentScreen(),
        );

      case addGuard:
        return MaterialPageRoute(
          builder: (_) => const AddGuardScreen(),
        );

      case createNotice:
        return MaterialPageRoute(
          builder: (_) => const CreateNoticeScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("No Route Found")),
          ),
        );
    }
  }
}