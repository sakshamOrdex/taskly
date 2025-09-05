import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:myapp/taskpage.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Map<String, dynamic>> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("tasks", jsonEncode(tasks));
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("tasks");
    if (data != null) {
      setState(() {
        tasks = List<Map<String, dynamic>>.from(jsonDecode(data));
        _sortTasks();
      });
    }
  }

  void _addTask(Map<String, dynamic> newTask) {
    setState(() {
      tasks.add(newTask);
      _sortTasks();
    });
    _saveTasks();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Task '${newTask["task"]}' added ✅")),
    );
  }

  void _deleteTask(int index) {
    final removedTask = tasks[index];
    setState(() {
      tasks.removeAt(index);
    });
    _saveTasks();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Task '${removedTask["task"]}' deleted ❌")),
    );
  }

  void _sortTasks() {
    tasks.sort((a, b) {
      try {
        final dateA = DateTime.parse(a["date"]);
        final dateB = DateTime.parse(b["date"]);
        return dateA.compareTo(dateB); // ascending order
      } catch (_) {
        return 0;
      }
    });
  }

  String _formatDate(String date) {
    try {
      final parsed = DateTime.parse(date);
      return DateFormat("MMM dd, yyyy").format(parsed);
    } catch (_) {
      return date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 8.0,
        toolbarHeight: 70,
        backgroundColor: const Color(0xFF0F1A24),
        title: const Text(
          "Taskly",
          style: TextStyle(
            fontSize: 22,
            color: Colors.white,
            fontFamily: "bold",
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              final newTask = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Taskpage()),
              );
              if (newTask != null) _addTask(newTask);
            },
            icon: const Icon(Icons.add, size: 28, color: Colors.white),
          ),
        ],
      ),
      body: tasks.isEmpty
          ? const Center(
              child: Text(
                "No tasks yet",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Dismissible(
                  key: ValueKey(task["task"] + index.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.red,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) => _deleteTask(index),
                  child: Card(
                    color: const Color(0xFF21364A),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(
                        radius: 20,
                        backgroundImage: AssetImage("assets/image/image.png"),
                        backgroundColor: Colors.transparent,
                      ),
                      title: Text(
                        task["task"] ?? "",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        "${_formatDate(task["date"])}   •    ${task["priority"]}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () => _deleteTask(index),
                      ),
                    ),
                  ),
                );
              },
            ),
      backgroundColor: const Color(0xFF0F1A24),
    );
  }
}
