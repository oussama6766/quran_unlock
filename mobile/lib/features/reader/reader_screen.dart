import 'package:flutter/material.dart';
import '../../core/api_client.dart';

class ReaderScreen extends StatefulWidget {
  final int surahId;
  final String surahName;

  const ReaderScreen({super.key, required this.surahId, required this.surahName});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  final _apiClient = ApiClient();
  int _currentVerse = 1;

  Future<void> _markProgress() async {
    try {
      await _apiClient.post('/progress/sync', {
        'surahId': widget.surahId,
        'lastVerse': _currentVerse,
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Reading progress saved!')),
        );
        Navigator.pop(context, true); // Return true to refresh home
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('سورة ${widget.surahName}')),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'بِسْمِ ٱللَّٰهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ\n\n'
                '[Quran Text Placeholder for Surah ${widget.surahId}]\n'
                'In production, this would render Uthmani fonts/images.',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: _markProgress,
              icon: const Icon(Icons.check_circle),
              label: const Text('إتمام القراءة (Unlock Next)'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
