import 'package:flutter/material.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn Polish (A1)'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _CategoryTile(
            title: 'Greetings',
            icon: Icons.handshake,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const VocabularyScreen(
                    title: 'Greetings',
                    words: {
                      'Hello': 'Cześć',
                      'Good morning': 'Dzień dobry',
                      'Good evening': 'Dobry wieczór',
                      'Goodbye': 'Do widzenia',
                      'Please': 'Proszę',
                      'Thank you': 'Dziękuję',
                    },
                  ),
                ),
              );
            },
          ),
          _CategoryTile(
            title: 'Food',
            icon: Icons.restaurant,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const VocabularyScreen(
                    title: 'Food',
                    words: {
                      'Water': 'Woda',
                      'Bread': 'Chleb',
                      'Coffee': 'Kawa',
                      'Tea': 'Herbata',
                      'Breakfast': 'Śniadanie',
                      'Dinner': 'Obiad',
                    },
                  ),
                ),
              );
            },
          ),
          _CategoryTile(
            title: 'Transport',
            icon: Icons.directions_bus,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const VocabularyScreen(
                    title: 'Transport',
                    words: {
                      'Bus': 'Autobus',
                      'Train': 'Pociąg',
                      'Ticket': 'Bilet',
                      'Station': 'Stacja',
                      'Airport': 'Lotnisko',
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: Icon(icon, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18),
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}

class VocabularyScreen extends StatelessWidget {
  final String title;
  final Map<String, String> words;

  const VocabularyScreen({
    super.key,
    required this.title,
    required this.words,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: words.entries.map((entry) {
          return Card(
            child: ListTile(
              title: Text(entry.value),
              subtitle: Text(entry.key),
            ),
          );
        }).toList(),
      ),
    );
  }
}