import 'package:flutter/material.dart';
import 'package:todo_app/style.dart';

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return ToDoPageView();
  }
}

class ToDoPageView extends State<ToDoPage> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, String>> toDoList = [];

  // Add new task
  void addTask() {
    String content = _controller.text.trim();
    if (content.isNotEmpty) {
      setState(() {
        toDoList.add({"My Task": content});
      });
      _controller.clear(); // Clear input after adding
    }
  }

  // Delete task
  void deleteTask(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: const Text(
          "To Do App",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            // Top input area
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: _controller,
                    decoration: AppInputDecoration("List Item"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: ElevatedButton(
                    onPressed: addTask,
                    child: const Text("Add"),
                    style: Appbuttonstyle(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Task list
            Expanded(
              child: ListView.builder(
                itemCount: toDoList.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(toDoList[index]["My Task"] ?? ""),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => deleteTask(index),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
