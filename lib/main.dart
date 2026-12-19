import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';
import 'screens/add_task_screen.dart';

void main() => runApp(const TodoApp());

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'To-Do App',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFF3F51B5),
      scaffoldBackgroundColor: const Color(0xFFF6F7FB),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: TextStyle(
            color: Color(0xFF1A1C2E),
            fontSize: 24,
            fontWeight: FontWeight.w800),
      ),
    ),
    initialRoute: '/',
    routes: {
      '/': (_) => const HomeScreen(),
      '/add': (_) => const AddTaskScreen(),
    },
  );
}