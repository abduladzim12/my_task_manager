import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../widgets/app_styles.dart';
import '../widgets/custom_widgets.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Future<void> _saveTask() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter title and description.')),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }

    await FirebaseFirestore.instance.collection('tasks').add({
      'title': title,
      'description': description,
      'createdAt': Timestamp.now(),
      'uid': user.uid,
    });

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.background,
      appBar: AppBar(
        title: const Text('Add Task'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('New Task', style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            const Text(
              'Add details for your new task below.',
              style: TextStyle(color: AppStyles.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 24),
            InputSection(
              child: TextField(
                controller: _titleController,
                decoration: AppStyles.inputDecoration(label: 'Title', icon: Icons.title),
              ),
            ),
            InputSection(
              child: TextField(
                controller: _descriptionController,
                decoration: AppStyles.inputDecoration(label: 'Description', icon: Icons.description),
                maxLines: 4,
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(label: 'Save Task', onPressed: _saveTask),
          ],
        ),
      ),
    );
  }
}
