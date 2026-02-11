import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const TodoApplication());
}

class TodoApplication extends StatelessWidget {
  const TodoApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "To-Do App",
      home: const HomeScreen(),
    );
  }
}

// Controller untuk mengelola state
class TaskController extends GetxController {
  // List tugas disimpan sebagai RxList
  final RxList<String> taskItems = <String>[].obs;

  void addNewItem(String value) {
    final cleanedValue = value.trim();
    if (cleanedValue.isEmpty) return;

    taskItems.add(cleanedValue);
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskController taskController = Get.put(TaskController());
    final TextEditingController inputController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do App"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: inputController,
                    decoration: const InputDecoration(
                      hintText: "Masukkan tugas baru",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) {
                      taskController.addNewItem(inputController.text);
                      inputController.clear();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {
                    taskController.addNewItem(inputController.text);
                    inputController.clear();
                  },
                  child: const Text("Tambah"),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Obx untuk rebuild otomatis saat data berubah
            Expanded(
              child: Obx(() {
                if (taskController.taskItems.isEmpty) {
                  return const Center(
                    child: Text("Daftar tugas masih kosong"),
                  );
                }

                return ListView.separated(
                  itemCount: taskController.taskItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: const Icon(Icons.check_circle_outline),
                      title: Text(taskController.taskItems[index]),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
