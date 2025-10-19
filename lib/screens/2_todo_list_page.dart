import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_card.dart';
import '../widgets/custom_app_bar.dart';
import 'package:table_calendar/table_calendar.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({Key? key}) : super(key: key);

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;

  void _showAddTaskSheet(BuildContext context) {
    String newTitle = '';
    bool isImportant = false;
    bool isUrgent = false;
    final initialDate = _selectedDay ?? DateTime.now();
    DateTime selectedDate = initialDate;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
                top: 20,
                left: 20,
                right: 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Tambah Tugas Baru', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  TextField(
                    autofocus: true,
                    decoration: const InputDecoration(labelText: 'Nama Tugas'),
                    onChanged: (value) => newTitle = value,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text('Penting?'),
                          Switch(
                            value: isImportant,
                            onChanged: (val) => setModalState(() => isImportant = val),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const Text('Mendesak?'),
                          Switch(
                            value: isUrgent,
                            onChanged: (val) => setModalState(() => isUrgent = val),
                          ),
                        ],
                      ),
                    ],
                  ),
                  ListTile(
                    leading: const Icon(Icons.calendar_today),
                    title: Text(
                      'Tenggat: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                    ),
                    onTap: () async {
                      final DateTime? picked = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime.now(),
                        lastDate: DateTime.now().add(const Duration(days: 365)),
                      );
                      if (picked != null && picked != selectedDate) {
                        setModalState(() {
                          selectedDate = picked;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      child: const Text('Simpan'),
                      onPressed: () {
                          if (newTitle.isNotEmpty) {
                          
                          context.read<TaskProvider>().addTask(
                                newTitle,
                                isImportant,
                                isUrgent,
                                selectedDate,
                              );
                          Navigator.of(ctx).pop();
                          if (_selectedDay == null) {
                            setState(() {
                              _selectedDay = selectedDate;
                              _focusedDay = selectedDate;
                            });
                          }
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final taskProvider = context.watch<TaskProvider>();
  final allTasks = taskProvider.allTasks;
  final filteredTasks = _selectedDay == null
    ? allTasks
    : allTasks.where((task) => isSameDay(task.dueDate, _selectedDay)).toList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Daftar Tugas'),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(8.0),
            child: TableCalendar(
              firstDay: DateTime.now().subtract(const Duration(days: 365)),
              lastDay: DateTime.now().add(const Duration(days: 365)),
              focusedDay: _focusedDay,
              calendarFormat: _calendarFormat,
              selectedDayPredicate: (day) {
                return isSameDay(_selectedDay, day);
              },
              onDaySelected: (selectedDay, focusedDay) {
                if (!isSameDay(_selectedDay, selectedDay)) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                }
              },
              onFormatChanged: (format) {
                if (_calendarFormat != format) {
                  setState(() {
                    _calendarFormat = format;
                  });
                }
              },
              eventLoader: (day) {
                return allTasks
                    .where((task) => isSameDay(task.dueDate, day))
                    .toList();
              },
            ),
          ),
          Expanded(
            child: allTasks.isEmpty
                ? const Center(child: Text('Belum ada tugas. Tambahkan satu!'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16.0),
                    itemCount: allTasks.length,
                    itemBuilder: (context, index) {
                      final task = allTasks[index];
                      if (_selectedDay == null || 
                          isSameDay(task.dueDate, _selectedDay)) {
                        return TaskCard(task: task);
                      }
                      return const SizedBox.shrink();
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}