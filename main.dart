
void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter TODO App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TodoHomePage(),
    );
  }
}

enum TodoStatus { pending, done, dismissed }

class TodoItem {
  TodoItem({
    required this.id,
    required this.title,
    this.time,
    this.status = TodoStatus.pending,
  });

  final String id;
  final String title;
  final TimeOfDay? time;
  TodoStatus status;
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final TextEditingController _controller = TextEditingController();
  final—
  final TextEditingController _controller = TextEditingController();
  final List<TodoItem> _items = [];
  TimeOfDay? _selectedTime;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final TimeOfDay initial = _selectedTime ?? TimeOfDay.now();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initial,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _addTodo() {
    final String text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _items.insert(
        0,
        TodoItem(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          title: text,
          time: _selectedTime,
        ),
      );
      _controller.clear();
      _selectedTime = null;
    });
  }

  void _toggleDone(TodoItem item) {
    setState(() {
      item.status = item.status == TodoStatus.done ? TodoStatus.pending : TodoStatus.done;
    });
  }

  void _toggleCross(TodoItem item) {—
void _deleteItem(TodoItem item) {
  setState(() {
    _items.removeWhere(
        (element) => element.id == item.id);
  });
  }
       @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO List'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _addTodo(),
                  decoration: const InputDecoration(
                    labelText: 'Enter a task',
                    border: OutlineInputBorder(),
                    prefixIcon:
                        Icon(Icons.task_alt),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _pickTime,
                        icon: const Icon(
                            Icons.access_time),
                        label: Text(
                          _selectedTime == null
                              ? 'Pick time'
                              : _selectedTime!
                                  .format(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton.icon(
                      onPressed: _addTodo,
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: _items.isEmpty
                ? const Center(
                    child: Text(
                        'No tasks yet. Add one above!'),
                  )
                : ListView.separated(
                    itemCount: _items.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final TodoItem item =
                          _items[index];
                      final bool isDone = item.status ==
                          TodoStatus.done;
                      final bool isDismissed =
                          item.status ==
                              TodoStatus.dismissed;
                      final bool hasStrikeThrough =
                          isDone || isDismissed;

                      return Dismissible(
                        key: ValueKey(item.id),
                        direction: DismissDirection
                            .endToStart,
                        onDismissed: (_) =>
                            _deleteItem(item),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment
                              .centerRight,
                          padding: const EdgeInsets
                              .only(right: 20),
                          child: const Icon(
                              Icons.delete,
                              color: Colors.white),
                        ),
                        child: ListTile(
                          title: Text(
                            item.title,
                            style: TextStyle(
                              decoration:
                                  hasStrikeThrough
                                      ? TextDecoration
                                          .lineThrough
                                      : TextDecoration
                                          .none,
                              color:
                                  hasStrikeThrough
                                      ? Colors.grey
                                      : null,
                            ),
                          ),
                          subtitle: item.time != null
                              ? Text(
                                  'Time: ${item.time!.format(context)}',
                                  style: TextStyle(
                                    decoration: hasStrikeThrough
                                        ? TextDecoration
                                            .lineThrough
                                        : TextDecoration
                                            .none,
                                    color: (color
                                        ? Colors.grey
                                        : null),
                                  ),
                                )
                              : null,
                          trailing: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip:
                                    'Mark done',
                                icon: Icon(
                                  Icons.check_circle,
                                  color: isDone
                                      ? Colors.green
                                      : Colors.grey,
                                ),
                                onPressed: () =>
                                    _toggleDone(item),
                              ),
                              IconButton(
                                tooltip:
                                    'Mark cancelled',
                                icon: Icon(
                                  Icons.cancel,
                                  color: isDismissed
                                      ? Colors.red
                                      : Colors.grey,
                                ),
                                onPressed: () =>
                                    _toggleCross(
                                        item),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
                               
    
