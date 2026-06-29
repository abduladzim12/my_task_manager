import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../widgets/app_styles.dart';
import '../widgets/custom_widgets.dart';

class EditTaskPage extends StatefulWidget {
  final String docId;

  const EditTaskPage({super.key, required this.docId});

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTask();
  }

  Future<void> _loadTask() async {
    final doc = await FirebaseFirestore.instance
        .collection('tasks')
        .doc(widget.docId)
        .get();

    if (doc.exists) {
      final data = doc.data() as Map<String, dynamic>;
      _titleController.text = data['title']?.toString() ?? '';
      _descriptionController.text = data['description']?.toString() ?? '';
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _updateTask() async {
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();

    if (title.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter title and description.')),
      );
      return;
    }

    await FirebaseFirestore.instance.collection('tasks').doc(widget.docId).update({
      'title': title,
      'description': description,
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
        title: const Text('Edit Task'),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Edit Task', style: Theme.of(context).textTheme.headlineLarge),
                    const SizedBox(height: 8),
                    const Text(
                      'Update the details and save your changes.',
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
                    PrimaryButton(label: 'Update Task', onPressed: _updateTask),
                  ],
                ),
              ),
      ),
    );
  }
}
