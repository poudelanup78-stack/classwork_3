import 'package:material_ui/material_ui.dart';
import 'aoc_page.dart';
import 'arithmetic_page.dart';
import 'simple_interest_page.dart';
import 'student_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _index = 0;

  static const _titles = [
    'Area of Circle',
    'Arithmetic',
    'Simple Interest',
    'Student Details',
  ];

  static const _pages = [
    AocPage(),
    ArithmeticPage(),
    SimpleInterestPage(),
    StudentPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      // IndexedStack keeps each page's input when you switch tabs.
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.circle_outlined), label: 'AOC'),
          BottomNavigationBarItem(
              icon: Icon(Icons.calculate), label: 'Arithmetic'),
          BottomNavigationBarItem(icon: Icon(Icons.percent), label: 'Interest'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Students'),
        ],
      ),
    );
  }
}
