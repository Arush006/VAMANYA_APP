import 'package:flutter/material.dart';

class DoctorTherapiesScreen extends StatefulWidget {
  const DoctorTherapiesScreen({super.key});

  @override
  State<DoctorTherapiesScreen> createState() => _DoctorTherapiesScreenState();
}

class _DoctorTherapiesScreenState extends State<DoctorTherapiesScreen> {
  int _selectedIndex = 2; // Therapies tab is selected

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFFF5F5F5); // Light grey background

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: const Color(0xFF00B4A6), // Teal theme like dashboard
        elevation: 0,
        automaticallyImplyLeading: false, // Remove back button/menu
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Circular logo
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17.5),
                child: Image.asset(
                  'assets/images/AYUR-SUTRA-LOGO.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback to icon if image not found
                    return const Icon(
                      Icons.spa,
                      color: Color(0xFF00B4A6),
                      size: 20,
                    );
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'AYUR-SUTRA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.access_time,
              size: 80,
              color: Color(0xFF00B4A6),
            ),
            SizedBox(height: 20),
            Text(
              'Therapies Screen',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFBC5202),
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Coming Soon...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF00B4A6),
          unselectedItemColor: const Color(0xFF9CA3AF),
          currentIndex: _selectedIndex,
          elevation: 0,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });

            // Navigate to different screens based on selected index
            if (index == 0) {
              // Home tab
              Navigator.pushReplacementNamed(context, '/doctor-dashboard');
            } else if (index == 1) {
              // Patients tab
              Navigator.pushReplacementNamed(context, '/doctor-patients');
            } else if (index == 2) {
              // Therapies tab - already on this screen
              // Do nothing, already on therapies screen
            } else if (index == 3) {
              // Reports tab
              Navigator.pushReplacementNamed(context, '/doctor-reports');
            }
            // Add more navigation for other tabs as needed
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              label: 'Patients',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.access_time),
              label: 'Therapies',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined),
              label: 'Reports',
            ),
          ],
        ),
      ),
    );
  }
}