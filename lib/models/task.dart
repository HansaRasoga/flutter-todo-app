import 'package:material_ui/material_ui.dart';

class Task {
  String title;
  String category;
  bool done;
  Task({required this.title, required this.category, this.done = false});
}

class Categories {
  static const names = ['Personal', 'Work', 'Study', 'Shopping'];

  static Color color(String c) {
    switch (c) {
      case 'Personal':
        return const Color(0xFF7E57C2);
      case 'Work':
        return const Color(0xFF1E88E5);
      case 'Study':
        return const Color(0xFF43A047);
      case 'Shopping':
        return const Color(0xFFFB8C00);
      default:
        return const Color(0xFF3F51B5);
    }
  }

  static IconData icon(String c) {
    switch (c) {
      case 'Personal':
        return Icons.person_outline;
      case 'Work':
        return Icons.work_outline;
      case 'Study':
        return Icons.menu_book_outlined;
      case 'Shopping':
        return Icons.shopping_bag_outlined;
      default:
        return Icons.apps;
    }
  }
}