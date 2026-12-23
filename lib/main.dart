import 'package:material_ui/material_ui.dart';
import 'screens/dashboard_page.dart';

void main() => runApp(const ClassworkApp());

class ClassworkApp extends StatelessWidget {
  const ClassworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Classwork 3',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF00695C),
        inputDecorationTheme:
            const InputDecorationTheme(border: OutlineInputBorder()),
      ),
      home: const DashboardPage(),
    );
  }
}
