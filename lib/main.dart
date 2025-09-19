import 'package:flutter/material.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/doctor/doctor_dashboard_screen.dart';
import 'screens/doctor/doctor_patient_screen.dart';
import 'screens/doctor/doctor_therapies_screen.dart';
import 'screens/doctor/doctor_report_screen.dart';
import 'screens/doctor/doctor_profile_screen.dart';
import 'screens/patient/patient_dashboard_screen.dart';

void main() {
  runApp(const AyurSutraApp());
}

class AyurSutraApp extends StatelessWidget {
  const AyurSutraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AyurSutra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/doctor-dashboard': (context) => const DoctorDashboardScreen(),
        '/doctor-patients': (context) => const DoctorPatientScreen(),
        '/doctor-therapies': (context) => const DoctorTherapiesScreen(),
        '/doctor-reports': (context) => const DoctorReportScreen(),
        '/doctor-profile': (context) => const DoctorProfileScreen(),
        '/patient-dashboard': (context) => const PatientDashboardScreen(),
      },
    );
  }
}