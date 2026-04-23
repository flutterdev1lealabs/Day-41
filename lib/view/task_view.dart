import 'package:flutter/material.dart';
import 'package:day41/controller/task_controller.dart';

class TaskNetworkView extends StatelessWidget {
  // 1. Initialize the Controller
  final TaskController _controller = TaskController();

  TaskNetworkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("JSON Network Data"),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),
      // 2. Use ListenableBuilder to "listen" to the Controller's notifyListeners()
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, child) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // 3. The Display Area
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey),
                    ),
                    // 4. ScrollView is necessary because JSON text is very long
                    child: SingleChildScrollView(
                      child: Text(
                        _controller.rawJson, // Shows the variable from Controller
                        style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                      ),
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),

                // 5. The Action Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => _controller.loadTasks(),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
                    child: const Text("FETCH RAW JSON", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}