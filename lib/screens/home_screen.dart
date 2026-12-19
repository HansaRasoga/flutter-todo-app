import 'package:material_ui/material_ui.dart';
import '../models/task.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [];
  String _filter = 'All';

  Future<void> _openAdd() async {
    final result = await Navigator.pushNamed(context, '/add');
    if (result is Task && mounted) {
      setState(() => _tasks.add(result));
      _showMessage('Task added');
    }
  }

  void _showMessage(String text, {SnackBarAction? action}) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(
        content: Text(text),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: action,
      ));
  }

  void _delete(Task t) {
    final index = _tasks.indexOf(t);
    if (index < 0) return;
    setState(() => _tasks.removeAt(index));
    _showMessage('Task deleted',
        action: SnackBarAction(
            label: 'UNDO',
            onPressed: () => setState(() {
              final at = index > _tasks.length ? _tasks.length : index;
              _tasks.insert(at, t);
            })));
  }

  Widget _summaryCard() {
    final total = _tasks.length;
    final done = _tasks.where((t) => t.done).length;
    final progress = total == 0 ? 0.0 : done / total;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF3F51B5), Color(0xFF7986CB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: const Color(0xFF3F51B5).withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 8)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Your progress',
            style: TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 4),
        Text('$done of $total tasks completed',
            style: const TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: Colors.white24,
            valueColor: const AlwaysStoppedAnimation(Colors.white),
          ),
        ),
      ]),
    );
  }

  Widget _filterChips() => SizedBox(
    height: 52,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      children: ['All', ...Categories.names].map((c) {
        final selected = _filter == c;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: ChoiceChip(
            avatar: Icon(Categories.icon(c),
                size: 18,
                color: selected ? Colors.white : Categories.color(c)),
            label: Text(c),
            selected: selected,
            showCheckmark: false,
            selectedColor: Categories.color(c),
            labelStyle: TextStyle(
                color: selected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600),
            onSelected: (_) => setState(() => _filter = c),
          ),
        );
      }).toList(),
    ),
  );

  Widget _taskTile(Task t) {
    final color = Categories.color(t.category);
    const margin = EdgeInsets.symmetric(horizontal: 16, vertical: 6);
    return Dismissible(
      key: ObjectKey(t),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: margin,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
            color: Colors.red.shade400, borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      onDismissed: (_) => _delete(t),
      child: Container(
        margin: margin,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4)),
          ],
        ),
        child: ListTile(
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          leading: Checkbox(
            value: t.done,
            shape: const CircleBorder(),
            activeColor: color,
            onChanged: (v) => setState(() => t.done = v!),
          ),
          title: Text(
            t.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: t.done ? Colors.grey : Colors.black87,
              decoration: t.done ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Categories.icon(t.category), size: 14, color: color),
                  const SizedBox(width: 4),
                  Text(t.category,
                      style: TextStyle(
                          color: color,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ]),
              ),
            ),
          ),
          trailing: IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.grey.shade600),
            onPressed: () => _delete(t),
          ),
        ),
      ),
    );
  }

  Widget _emptyState() => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Image.asset('assets/empty.png', width: 150),
      const SizedBox(height: 16),
      Text(
        _filter == 'All' ? 'No tasks yet' : 'No $_filter tasks',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 6),
      Text('Tap Add to create your first task',
          style: TextStyle(color: Colors.grey.shade600)),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final visible = _filter == 'All'
        ? _tasks
        : _tasks.where((t) => t.category == _filter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAdd,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: Column(children: [
        _summaryCard(),
        _filterChips(),
        Expanded(
          child: visible.isEmpty
              ? _emptyState()
              : ListView.builder(
            padding: const EdgeInsets.only(bottom: 90),
            itemCount: visible.length,
            itemBuilder: (_, i) => _taskTile(visible[i]),
          ),
        ),
      ]),
    );
  }
}