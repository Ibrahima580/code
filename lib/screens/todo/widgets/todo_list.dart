import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../generated/l10n.dart';

class TodoList extends StatelessWidget {
  final List<Map<String, dynamic>> todos;
  final Function(int, bool) onToggle;
  final Function(int) onDelete;

  const TodoList({
    super.key,
    required this.todos,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (todos.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 64,
              color: AppTheme.textColor.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              S.of(context).noTasks,
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.textColor.withOpacity(0.6),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              S.of(context).addFirstTask,
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.textColor.withOpacity(0.4),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];
        return _buildTodoItem(context, todo);
      },
    );
  }

  Widget _buildTodoItem(BuildContext context, Map<String, dynamic> todo) {
    final isCompleted = todo['completed'] == 1;
    
    return Dismissible(
      key: Key(todo['id'].toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Icon(
          Icons.delete,
          color: Colors.white,
          size: 24,
        ),
      ),
      onDismissed: (direction) {
        onDelete(todo['id']);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).taskDeleted),
            backgroundColor: Colors.red,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: GestureDetector(
              onTap: () => onToggle(todo['id'], !isCompleted),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isCompleted ? AppTheme.primaryColor : Colors.grey,
                    width: 2,
                  ),
                  color: isCompleted ? AppTheme.primaryColor : Colors.transparent,
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
            title: Text(
              todo['title'],
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isCompleted 
                    ? AppTheme.textColor.withOpacity(0.5)
                    : AppTheme.textColor,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: todo['description'] != null && todo['description'].isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      todo['description'],
                      style: TextStyle(
                        fontSize: 14,
                        color: isCompleted 
                            ? AppTheme.textColor.withOpacity(0.3)
                            : AppTheme.textColor.withOpacity(0.7),
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  )
                : null,
            trailing: _buildPriorityIndicator(todo['priority']),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityIndicator(String priority) {
    Color color;
    IconData icon;
    
    switch (priority) {
      case 'high':
        color = Colors.red;
        icon = Icons.priority_high;
        break;
      case 'medium':
        color = Colors.orange;
        icon = Icons.remove;
        break;
      case 'low':
        color = Colors.green;
        icon = Icons.keyboard_arrow_down;
        break;
      default:
        color = Colors.grey;
        icon = Icons.remove;
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Icon(
        icon,
        size: 16,
        color: color,
      ),
    );
  }
}
