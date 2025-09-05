import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Taskpage extends StatefulWidget {
  const Taskpage({super.key});

  @override
  State<Taskpage> createState() => _TaskpageState();
}

class _TaskpageState extends State<Taskpage> {
  final TextEditingController _task = TextEditingController();
  final TextEditingController _date = TextEditingController();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      _date.text =
          "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
    }
  }

  final List<String> _dropdownItems = ['Low', 'Medium', 'High'];
  String _selectedItem = 'Low';

  void _createTask() {
    if (_task.text.isNotEmpty && _date.text.isNotEmpty) {
      Navigator.pop(context, {
        "task": _task.text,
        "date": _date.text,
        "priority": _selectedItem,
        "done": false,
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all the fields")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 8.0,
        toolbarHeight: 70,
        backgroundColor: const Color(0xFF0F1A24),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(CupertinoIcons.back, color: Colors.white, size: 28),
        ),
        title: const Text(
          "New Task",
          style: TextStyle(
            fontSize: 22,
            fontFamily: "bold",
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        color: const Color(0xFF0F1A24),
        padding: const EdgeInsets.all(17.0),
        child: Column(
          children: [
            const SizedBox(height: 30),
            _buildInputField(controller: _task, hint: "Enter task"),
            const SizedBox(height: 20),
            _buildInputField(
              controller: _date,
              hint: "Select Date",
              readOnly: true,
              onTap: () => _selectDate(context),
              suffix: const Icon(Icons.calendar_today, color: Colors.white),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF21364A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: DropdownButton<String>(
                value: _selectedItem,
                isExpanded: true,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
                dropdownColor: const Color(0xFF21364A),
                items: _dropdownItems.map((String option) {
                  return DropdownMenuItem<String>(
                    value: option,
                    child: Text(option),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedItem = newValue!;
                  });
                },
                underline: const SizedBox(),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: SizedBox(
        width: 330,
        height: 50,
        child: ElevatedButton(
          onPressed: _createTask,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF3D99F5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text(
            "Create Task",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    bool readOnly = false,
    VoidCallback? onTap,
    Widget? suffix,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white70),
        suffixIcon: suffix,
        filled: true,
        fillColor: const Color(0xFF21364A),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
