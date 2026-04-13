// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';

// class TestChartPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('تجربة fl_chart'), centerTitle: true),
//       body: ListView(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(20.0),
//             child: Column(
//               children: [
//                 // رسم بياني خطي
//                 SizedBox(
//                   height: 300,
//                   child: LineChart(
//                     LineChartData(
//                       gridData: FlGridData(show: true),
//                       titlesData: FlTitlesData(show: true),
//                       borderData: FlBorderData(
//                         show: true,
//                         border: Border.all(color: Colors.blue, width: 1),
//                       ),
//                       minX: 0,
//                       maxX: 6,
//                       minY: 0,
//                       maxY: 6,
//                       lineBarsData: [
//                         LineChartBarData(
//                           spots: [
//                             FlSpot(0, 3),
//                             FlSpot(1, 1),
//                             FlSpot(2, 4),
//                             FlSpot(3, 2),
//                             FlSpot(4, 5),
//                             FlSpot(5, 1),
//                             FlSpot(6, 4),
//                           ],
//                           isCurved: true,
//                           color: Colors.blue,
//                           dotData: FlDotData(show: true),
//                           belowBarData: BarAreaData(show: false),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
          
//                 const SizedBox(height: 20),
          
//                 // رسم بياني دائري
//                 SizedBox(
//                   height: 300,
//                   child: PieChart(
//                     PieChartData(
//                       sectionsSpace: 0,
//                       centerSpaceRadius: 70,
//                       sections: [
//                         PieChartSectionData(
//                           color: Colors.red,
//                           value: 40,
//                           title: '40%',
//                           radius: 50,
//                           titleStyle: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                         PieChartSectionData(
//                           color: Colors.blue,
//                           value: 30,
//                           title: '30%',
//                           radius: 50,
//                           titleStyle: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                         PieChartSectionData(
//                           color: Colors.green,
//                           value: 30,
//                           title: '30%',
//                           radius: 50,
//                           titleStyle: const TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AllChartsDemo extends StatefulWidget {
  @override
  _AllChartsDemoState createState() => _AllChartsDemoState();
}

class _AllChartsDemoState extends State<AllChartsDemo> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('جميع الرسوم البيانية')),
      body: _buildChart(_currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'خطي'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'أعمدة'),
          BottomNavigationBarItem(icon: Icon(Icons.pie_chart), label: 'دائري'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline), label: 'رادار'),
        ],
      ),
    );
  }

  Widget _buildChart(int index) {
    switch (index) {
      case 0:
        return _buildLineChart();
      case 1:
        return _buildBarChart();
      case 2:
        return _buildPieChart();
      case 3:
        return _buildRadarChart();
      default:
        return _buildLineChart();
    }
  }

  Widget _buildLineChart() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: LineChart(
        LineChartData(
          lineTouchData: LineTouchData(enabled: true),
          gridData: FlGridData(show: true),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = [
                    'أحد',
                    'إثنين',
                    'ثلاثاء',
                    'أربعاء',
                    'خميس',
                    'جمعة',
                    'سبت',
                  ];
                  return Text(days[value.toInt() % 7]);
                },
              ),
            ),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Colors.grey),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 3),
                FlSpot(1, 5),
                FlSpot(2, 2),
                FlSpot(3, 4),
                FlSpot(4, 6),
                FlSpot(5, 3),
                FlSpot(6, 5),
              ],
              isCurved: true,
              color: Colors.blue,
              barWidth: 4,
              belowBarData: BarAreaData(show: true),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBarChart() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          barTouchData: BarTouchData(enabled: true),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const months = ['يناير', 'فبراير', 'مارس', 'أبريل'];
                  return Text(months[value.toInt() - 1]);
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: true),
          barGroups: [
            BarChartGroupData(
              x: 1,
              barRods: [BarChartRodData(toY: 8, color: Colors.red)],
            ),
            BarChartGroupData(
              x: 2,
              barRods: [BarChartRodData(toY: 10, color: Colors.blue)],
            ),
            BarChartGroupData(
              x: 3,
              barRods: [BarChartRodData(toY: 6, color: Colors.green)],
            ),
            BarChartGroupData(
              x: 4,
              barRods: [BarChartRodData(toY: 9, color: Colors.orange)],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChart() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: PieChart(
        PieChartData(
          centerSpaceRadius: 60,
          sections: [
            PieChartSectionData(
              color: Colors.red,
              value: 25,
              title: '25%',
              radius: 50,
            ),
            PieChartSectionData(
              color: Colors.blue,
              value: 35,
              title: '35%',
              radius: 50,
            ),
            PieChartSectionData(
              color: Colors.green,
              value: 20,
              title: '20%',
              radius: 50,
            ),
            PieChartSectionData(
              color: Colors.yellow,
              value: 20,
              title: '20%',
              radius: 50,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadarChart() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: RadarChart(
        RadarChartData(
          dataSets: [
            RadarDataSet(
              dataEntries: [
                RadarEntry(value: 8),
                RadarEntry(value: 6),
                RadarEntry(value: 9),
                RadarEntry(value: 7),
                RadarEntry(value: 8),
              ],
              // color: Colors.blue.withOpacity(0.5),
            ),
          ],
          radarShape: RadarShape.polygon,
          tickCount: 5,
          titleTextStyle: const TextStyle(color: Colors.black, fontSize: 12),
        ),
      ),
    );
  }
}
