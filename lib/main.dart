import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaskMaster - Test Flutter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

class Task {
  String title;
  bool done;
  Task(this.title, {this.done = false});
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Task> _tasks = [];
  final TextEditingController _controller = TextEditingController();

  void _addTask(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    setState(() {
      _tasks.insert(0, Task(t));
      _controller.clear();
    });
  }

  void _removeTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  void _toggleDone(int index, bool? val) {
    setState(() {
      _tasks[index].done = val ?? false;
    });
  }

  void _clearCompleted() {
    setState(() {
      _tasks.removeWhere((t) => t.done);
    });
  }

  void _showEditDialog(int index) {
    final editController = TextEditingController(text: _tasks[index].title);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit tugas'),
        content: TextField(controller: editController, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final text = editController.text.trim();
              if (text.isNotEmpty) {
                setState(() {
                  _tasks[index].title = text;
                });
              }
              Navigator.pop(context);
            },
            child: Text('Simpan'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TaskMaster - Test Flutter'),
        actions: [
          IconButton(
            icon: Icon(Icons.info_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AboutPage()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.delete_sweep),
            tooltip: 'Hapus semua selesai',
            onPressed: _clearCompleted,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _tasks.isEmpty
                ? Center(child: Text('Belum ada tugas. Tambah di bawah.'))
                : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return Dismissible(
                        key: ValueKey('$index-${task.title}'),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => _removeTask(index),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.done,
                            onChanged: (v) => _toggleDone(index, v),
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.done
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          trailing: IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              _showEditDialog(index);
                            },
                          ),
                          onTap: () => _toggleDone(index, !task.done),
                        ),
                      );
                    },
                  ),
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: InputDecoration(
                        hintText: 'Tambah tugas baru...',
                        border: OutlineInputBorder(),
                      ),
                      onSubmitted: _addTask,
                    ),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    child: Text('Tambah'),
                    onPressed: () => _addTask(_controller.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.refresh),
        tooltip: 'Reset semua tugas',
        onPressed: () {
          setState(() {
            _tasks.clear();
          });
        },
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tentang')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TaskMaster - aplikasi sederhana untuk mengetes Flutter pada Android',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text(
              'Fitur:\n• Menambah tugas\n• Tandai selesai\n• Hapus dengan swipe\n• Edit tugas\n• Hot reload bekerja',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 12),
            Text(
              'Instruksi singkat:\n1. Jalankan app lewat `flutter run`.\n2. Lakukan perubahan di kode lalu tekan hot reload (r) untuk melihat langsung.',
              style: TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}
