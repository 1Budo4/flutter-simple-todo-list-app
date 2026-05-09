import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_list_app/models/tasks.dart';

class ToDoList extends StatelessWidget {
  const ToDoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ToDo List'), centerTitle: true),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/add-task-screen'),
        child: const Icon(Icons.add),
      ),
      body: Consumer<Tasks>(
        builder: (context, db, child) {
          return ListView.builder(
            itemCount: db.tasks.length,
            itemBuilder: (BuildContext context, index) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: db.tasks[index].isCompleted
                      ? Colors.green[900]
                      : const Color.fromARGB(255, 138, 33, 19),
                  borderRadius: BorderRadius.circular(50),
                ),

                margin: EdgeInsets.all(15),
                child: ListTile(
                  title: Text(
                    db.tasks[index].title,
                    style: TextStyle(
                      decoration: db.tasks[index].isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  titleTextStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  trailing: Wrap(
                    children: [
                      Checkbox(
                        value: db.tasks[index].isCompleted,
                        onChanged: (_) {
                          context.read<Tasks>().checkTask(index);
                        },
                      ),
                      IconButton(
                        onPressed: () {
                          context.read<Tasks>().removeTask(index);
                        },
                        icon: const Icon(Icons.delete),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
