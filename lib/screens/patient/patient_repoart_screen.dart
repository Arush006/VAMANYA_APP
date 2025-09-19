import 'package:flutter/material.dart';

class MainScaffold extends StatefulWidget {
  final Widget body;
  final String title;

  const MainScaffold({
    required this.body,
    this.title = 'Ayushutra', // Default title
    super.key,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {}
  int _selectedIndex = 0; // To track the selected tab

  // Navigation logic when a tab is tapped
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // Navigate to the correct screen based on index
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/doctor-dashboard');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/doctor-therapies');
        break;
      case 2:
        // Assuming a schedule screen will be added
        // Navigator.pushReplacementNamed(context, '/schedule');
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Schedule Screen Coming Soon!')));
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/patient-history'); // Using patient history as reports
        break;
      case 4:
        // Feedback Form navigation will be added here
        // Navigator.pushReplacementNamed(context, '/feedback');
         ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Feedback Form Coming Soon!')));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Step 1: Add the Header (AppBar)
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Handle menu button press
          },
        ),
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              // Handle notification button press
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () {
              // Handle profile button press
            },
          ),
        ],
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),

      // The body of the screen will be whatever widget you pass
      body: widget.body,

      // Step 2: Add the Footer (BottomNavigationBar)
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.spa_outlined),
            label: 'Therapies',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.feedback_outlined), // Feedback icon added
            label: 'Feedback', // Feedback label added
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context