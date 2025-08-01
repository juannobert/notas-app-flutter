import 'package:flutter/material.dart';

class ToDOTile extends StatelessWidget {
  final String taskName;
  final bool taskCompleted;
  final Function(bool?)? onChanged;

  const ToDOTile({
    super.key,
    required this.taskName,
    required this.taskCompleted,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius:
              BorderRadius.circular(8),
          color: Colors.yellow,
        ),
        child: Row(
          children: [
            Text("Texto Task"),
            Checkbox(
              value: taskCompleted,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
