import 'package:flutter/material.dart';

class DoctorReportScreen extends StatefulWidget {
  const DoctorReportScreen({super.key});

  @override
  State<DoctorReportScreen> createState() => _DoctorReportScreenState();
}

class _DoctorReportScreenState extends State<DoctorReportScreen> {
  int _selectedIndex = 3; // Reports tab is selected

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
      body: const PatientListScreen(),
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
              // Therapies tab
              Navigator.pushReplacementNamed(context, '/doctor-therapies');
            } else if (index == 3) {
              // Reports tab - already on this screen
              // Do nothing, already on reports screen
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

// Patient Data Model
// This class holds the structure for a patient's data.
class Patient {
  final String id;
  final String name;
  final String lastVisit;
  final String imageUrl;
  final Map<String, String> vitals;
  final List<String> prescriptions;
  final List<String> reports;

  Patient({
    required this.id,
    required this.name,
    required this.lastVisit,
    required this.imageUrl,
    required this.vitals,
    required this.prescriptions,
    required this.reports,
  });
}

// Patient List Screen
// This is the main screen that shows the list of all patients.
class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  // Dummy data for patients
  final List<Patient> _patients = [
    Patient(
        id: 'P001',
        name: 'Evelyn Reed',
        lastVisit: 'July 18, 2024',
        imageUrl: 'https://i.pravatar.cc/150?img=1',
        vitals: {'BP': '120/80 mmHg', 'Temp': '98.6°F', 'Pulse': '72 bpm'},
        prescriptions: ['Paracetamol 500mg', 'Amoxicillin 250mg'],
        reports: ['Blood Test - Normal']),
    Patient(
        id: 'P002',
        name: 'Alan Grant',
        lastVisit: 'July 15, 2024',
        imageUrl: 'https://i.pravatar.cc/150?img=3',
        vitals: {'BP': '130/85 mmHg', 'Temp': '99.1°F', 'Pulse': '80 bpm'},
        prescriptions: ['Ibuprofen 400mg'],
        reports: ['X-Ray - Clear']),
    Patient(
        id: 'P003',
        name: 'Sarah Connor',
        lastVisit: 'July 12, 2024',
        imageUrl: 'https://i.pravatar.cc/150?img=5',
        vitals: {'BP': '118/78 mmHg', 'Temp': '98.4°F', 'Pulse': '68 bpm'},
        prescriptions: ['Cetirizine 10mg', 'Vitamin D Supplement'],
        reports: ['Ultrasound - Pending']),
    Patient(
        id: 'P004',
        name: 'John Watson',
        lastVisit: 'July 10, 2024',
        imageUrl: 'https://i.pravatar.cc/150?img=7',
        vitals: {'BP': '125/82 mmHg', 'Temp': '98.7°F', 'Pulse': '75 bpm'},
        prescriptions: ['Aspirin 75mg'],
        reports: ['ECG - Normal']),
    Patient(
        id: 'P005',
        name: 'Bruce Wayne',
        lastVisit: 'July 08, 2024',
        imageUrl: 'https://i.pravatar.cc/150?img=9',
        vitals: {'BP': '122/81 mmHg', 'Temp': '98.5°F', 'Pulse': '70 bpm'},
        prescriptions: ['Multivitamins'],
        reports: ['MRI - Scheduled']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Your Patients', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.filter_list, color: Colors.black54),
                    label: const Text('Filter', style: TextStyle(color: Colors.black54)),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: 'Search by patient name or ID...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12.0),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Patient List Card
              Expanded(
                child: Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12.0)),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        child: Row(
                          children: [
                            const Expanded(flex: 4, child: Text('PATIENT NAME', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                            const Expanded(flex: 3, child: Text('LAST VISIT', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold))),
                            Expanded(flex: 1, child: Container(alignment: Alignment.center, child: const Text('ACTIONS', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)))),
                          ],
                        ),
                      ),
                      const Divider(height: 1),
                      Expanded(
                        child: ListView.separated(
                          itemCount: _patients.length,
                          separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
                          itemBuilder: (context, index) {
                            final patient = _patients[index];
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => PatientRecordScreen(patient: patient)),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 4,
                                      child: Row(
                                        children: [
                                          CircleAvatar(backgroundImage: NetworkImage(patient.imageUrl)),
                                          const SizedBox(width: 12),
                                          Text(patient.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ),
                                    Expanded(flex: 3, child: Text(patient.lastVisit, style: const TextStyle(color: Colors.black54))),
                                    Expanded(
                                      flex: 1,
                                      child: Container(alignment: Alignment.center, child: const Icon(Icons.visibility_outlined, color: Colors.black54)),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const Divider(height: 1),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Showing 1-5 of 20', style: TextStyle(color: Colors.grey)),
                            Row(
                              children: [
                                IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)),
                                IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
                              ],
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 4. Patient Record Screen
// This screen opens when a patient is tapped from the list.
class PatientRecordScreen extends StatelessWidget {
  final Patient patient;

  const PatientRecordScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(patient.name),
        backgroundColor: Colors.white,
        elevation: 1,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Row(
            children: [
              CircleAvatar(radius: 40, backgroundImage: NetworkImage(patient.imageUrl)),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(patient.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('ID: ${patient.id}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  Text('Last Visit: ${patient.lastVisit}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                ],
              )
            ],
          ),
          const Divider(height: 32),
          _buildRecordCard(title: 'Vital Signs', icon: Icons.monitor_heart, iconColor: Colors.red, data: patient.vitals),
          const SizedBox(height: 16),
          _buildRecordCard(title: 'Prescriptions', icon: Icons.medical_services, iconColor: Colors.blue, data: patient.prescriptions),
          const SizedBox(height: 16),
          _buildRecordCard(title: 'Lab Reports', icon: Icons.science, iconColor: Colors.green, data: patient.reports),
        ],
      ),
    );
  }

  Widget _buildRecordCard({required String title, required IconData icon, required Color iconColor, required dynamic data}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 8),
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const Divider(height: 24),
            if (data is Map<String, String>)
              ...data.entries.map((entry) => ListTile(
                    title: Text(entry.key),
                    trailing: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.bold)),
                  )),
            if (data is List<String>)
              ...data.map((item) => ListTile(
                    leading: const Icon(Icons.circle, size: 8),
                    title: Text(item),
                  )),
          ],
        ),
      ),
    );
  }
}