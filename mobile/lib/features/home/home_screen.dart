import 'package:flutter/material.dart';
import '../../core/api_client.dart';
import '../reader/reader_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _apiClient = ApiClient();
  List<dynamic> _surahs = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await _apiClient.get('/quran/surahs');
      setState(() {
        _surahs = data;
        _isLoading = false;
      });
    } catch (e) {
      // In real app, handle error
      setState(() => _isLoading = false);
      // For demo, if API fails (mock data)
      _surahs = List.generate(114, (index) => {
        'id': index + 1,
        'number': index + 1,
        'arabic_name': 'سورة ${index + 1}',
        'english_name': 'Surah ${index + 1}',
      });
    }
  }

  void _openSurah(dynamic surah) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReaderScreen(surahId: surah['number'], surahName: surah['arabic_name']),
      ),
    ).then((_) => _loadData()); // Refresh on return
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quran Unlock')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _surahs.length,
              itemBuilder: (context, index) {
                final surah = _surahs[index];
                return ListTile(
                  leading: CircleAvatar(child: Text('${surah['number']}')),
                  title: Text(surah['arabic_name'], style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(surah['english_name']),
                  trailing: const Icon(Icons.lock_open, color: Colors.green), // Logic needed for lock/unlock
                  onTap: () => _openSurah(surah),
                );
              },
            ),
    );
  }
}
