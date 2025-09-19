import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PatientDashboardScreen extends StatelessWidget {
  const PatientDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Patient Dashboard',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              // Section 1: Summary Cards
              _buildSummaryCards(),

              const SizedBox(height: 24),

              // Section 2: Upcoming Sessions
              _buildUpcomingSessions(),

              const SizedBox(height: 24),

              // Section 3: Progress Graph
              _buildProgressGraph(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the top row of summary cards.
  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _buildInfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Patient', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 8),
                const Text('Ravi Kumar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const Text('Age: 35', style: TextStyle(color: Colors.black54)),
                const Text('Gender: Male', style: TextStyle(color: Colors.black54)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildInfoCard(
            child: Column(
              children: [
                const Text('Sessions Attended', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                const Text('2', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 36)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildInfoCard(
            child: Column(
              children: [
                const Text('Upcoming Appointments', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 12),
                const Text('2', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 36)),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  /// Helper to create a styled info card.
  Widget _buildInfoCard({required Widget child}) {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        height: 120, // Giving a fixed height to align them
        child: child,
      ),
    );
  }

  /// Builds the upcoming sessions list section.
  Widget _buildUpcomingSessions() {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Upcoming Sessions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // ExpansionTile allows for tappable list items that show more details
            ExpansionTile(
              title: const Text('Abhyanga Massage', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Practitioner: Dr. Meena | Date: Sep 19, 2025 | Time: 10:00'),
              shape: const Border(), // Removes border when expanded
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Description: This is a full-body warm oil massage aimed at detoxification and rejuvenation. Please arrive 15 minutes early.'
                  ),
                ),
              ],
            ),
            const Divider(height: 1),
            ExpansionTile(
              title: const Text('Pizhichil', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Practitioner: Dr. Meena | Date: Sep 21, 2025 | Time: 11:00'),
              shape: const Border(),
              children: [
                 Container(
                  padding: const EdgeInsets.all(16.0),
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'Description: A therapeutic treatment involving a continuous stream of warm herbal oil poured over the body. It is beneficial for joint pain and muscle tension.'
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the progress graph section using fl_chart.
  Widget _buildProgressGraph() {
    return Card(
      elevation: 2,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Progress Graph',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Row(
                  children: [
                    _buildLegendItem(Colors.blue, 'Pain Level'),
                    const SizedBox(width: 16),
                    _buildLegendItem(Colors.green, 'Mobility'),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 200,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 28, interval: 2)),
                    bottomTitles: AxisTitles(sideTitles: _bottomTitles),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: 5,
                  minY: 0,
                  maxY: 10,
                  lineBarsData: [
                    // Pain Level Data
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 8),
                        FlSpot(1, 6.5),
                        FlSpot(2, 7),
                        FlSpot(3, 4),
                        FlSpot(4, 5),
                        FlSpot(5, 2.5),
                      ],
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(show: false),
                    ),
                    // Mobility Data
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 1),
                        FlSpot(1, 3),
                        FlSpot(2, 2),
                        FlSpot(3, 4),
                        FlSpot(4, 3),
                        FlSpot(5, 6.2),
                      ],
                      isCurved: true,
                      color: Colors.green,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: true),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
          ),
        ),
        const SizedBox(width: 4),
        Text(text),
      ],
    );
  }

  SideTitles get _bottomTitles => SideTitles(
    showTitles: true,
    reservedSize: 22,
    getTitlesWidget: (value, meta) {
      String text = '';
      switch (value.toInt()) {
        case 0:
          text = 'Wk 1';
          break;
        case 1:
          text = 'Wk 2';
          break;
        case 2:
          text = 'Wk 3';
          break;
        case 3:
          text = 'Wk 4';
          break;
        case 4:
          text = 'Wk 5';
          break;
        case 5:
          text = 'Wk 6';
          break;
      }
      return Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12));
    },
  );
}