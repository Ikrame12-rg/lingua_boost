import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Progress'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _ProgressItem(
              title: 'Words learned',
              value: '12',
              onTap: () {
                _showMessage(context, 'You have learned 12 words so far.');
              },
            ),
            _ProgressItem(
              title: 'Lessons completed',
              value: '3',
              onTap: () {
                _showMessage(context, 'You completed 3 lessons.');
              },
            ),
            _ProgressItem(
              title: 'Current level',
              value: 'A1',
              onTap: () {
                _showMessage(context, 'You are currently at A1 level.');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _ProgressItem extends StatelessWidget {
  final String title;
  final String value;
  final VoidCallback onTap;

  const _ProgressItem({
    required this.title,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: ListTile(
          title: Text(title),
          trailing: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
