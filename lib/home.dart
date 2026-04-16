import 'package:flutter/material.dart';

class MyTextWidget extends StatelessWidget {
  final String label;
  const MyTextWidget({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.blueAccent,
      ),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final TextEditingController _controller = TextEditingController();

  String _priority = 'Medium';
  final List<String> _tasks = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void addTask() {
    setState(() {
      if (_controller.text.isNotEmpty) {
        _tasks.add("Task: ${_controller.text} | Priority: $_priority");
        _controller.clear();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Enter a task first")),
        );
      }
    });
  }

  void deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("TaskFlow Lite"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const MyTextWidget(label: "Add New Task"),

            const SizedBox(height: 15),

            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Task Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.task),
              ),
            ),

            const SizedBox(height: 15),

            const Text("Priority:"),
            DropdownButton<String>(
              value: _priority,
              isExpanded: true,
              items: ['High', 'Medium', 'Low']
                  .map((p) => DropdownMenuItem(
                value: p,
                child: Text(p),
              ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _priority = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: addTask,
                icon: const Icon(Icons.add),
                label: const Text("Add Task"),
              ),
            ),

            const Divider(height: 40),

            const MyTextWidget(label: "Tasks List"),

            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _tasks.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.check_circle, color: Colors.blue),
                    title: Text(_tasks[index]),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => deleteTask(index),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}