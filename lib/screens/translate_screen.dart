import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class TranslateScreen extends StatefulWidget {
  const TranslateScreen({super.key});

  @override
  State<TranslateScreen> createState() => _TranslateScreenState();
}

class _TranslateScreenState extends State<TranslateScreen> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';
  bool _isLoading = false;
  bool _englishToPolish = true;

  Future<void> _translate() async {
  final text = _controller.text
      .trim()
      .replaceAll(
        RegExp(r'[^\w\sąćęłńóśżźĄĆĘŁŃÓŚŻŹ]'),
        '',
      );

  if (text.isEmpty) {
    setState(() {
      _result = 'Please enter some text.';
    });
    return;
  }

  setState(() {
    _isLoading = true;
    _result = '';
  });

  final source = _englishToPolish ? 'en' : 'pl';
  final target = _englishToPolish ? 'pl' : 'en';

  try {
    final response = await http.post(
      Uri.parse('https://translate.argosopentech.com/translate'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'q': text,
        'source': source,
        'target': target,
        'format': 'text',
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _result = data['translatedText'] ?? 'No translation found.';
      });
    } else {
      setState(() {
        _result =
            'Translation service unavailable. Please try again later.';
      });
    }
  } catch (e) {
    setState(() {
      _result = 'Network error. Check your internet connection.';
    });
  }

  setState(() {
    _isLoading = false;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Translate'),
      ),
      body: Center(
        child: SizedBox(
          width: 400,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(
                    _englishToPolish
                        ? 'English → Polish'
                        : 'Polish → English',
                  ),
                  value: _englishToPolish,
                  onChanged: (value) {
                    setState(() {
                      _englishToPolish = value;
                    });
                  },
                ),
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Enter text',
                    border: OutlineInputBorder(),
                  ),
                  minLines: 1,
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _translate,
                    child: _isLoading
                        ? const SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Translate text'),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  _result,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
