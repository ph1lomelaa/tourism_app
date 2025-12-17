import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

// ЗАПУСТИ ЭТОТ ФАЙЛ ОДИН РАЗ для загрузки данных
// Положи в lib/seed_data.dart
// Затем: flutter run lib/seed_data.dart -d macos

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const SeedDataApp());
}

class SeedDataApp extends StatelessWidget {
  const SeedDataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Загрузка данных')),
        body: const SeedDataScreen(),
      ),
    );
  }
}

class SeedDataScreen extends StatefulWidget {
  const SeedDataScreen({super.key});

  @override
  State<SeedDataScreen> createState() => _SeedDataScreenState();
}

class _SeedDataScreenState extends State<SeedDataScreen> {
  String _status = 'Готов к загрузке';
  bool _isLoading = false;

  Future<void> _seedData() async {
    setState(() {
      _isLoading = true;
      _status = 'Загрузка данных...';
    });

    try {
      final firestore = FirebaseFirestore.instance;
      
      final attractions = [
        {
          'name': 'Baiterek Tower',
          'location': 'Astana, Kazakhstan',
          'description': 'Symbol of modern Kazakhstan',
          'price': 2500,
          'rating': 4.8,
          'reviews': 523,
          'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/43/Astana_-_Bayterek_Tower_%282%29.jpg/800px-Astana-Bayterek_Tower_%282%29.jpg',
          'category': 'Monument',
          'duration': '1-2 hours',
          'maxGuests': 50,
          'availableTimes': ['09:00', '10:00', '11:00', '14:00', '15:00', '16:00'],
        },
        {
          'name': 'Big Almaty Lake',
          'location': 'Almaty Region, Kazakhstan',
          'description': 'Stunning alpine lake',
          'price': 3500,
          'rating': 4.9,
          'reviews': 892,
          'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Big_Almaty_Lake.jpg/800px-Big_Almaty_Lake.jpg',
          'category': 'Nature',
          'duration': '3-4 hours',
          'maxGuests': 30,
          'availableTimes': ['08:00', '09:00', '10:00', '11:00'],
        },
        {
          'name': 'Charyn Canyon',
          'location': 'Almaty Region, Kazakhstan',
          'description': 'Kazakhstan\'s Grand Canyon',
          'price': 8000,
          'rating': 4.7,
          'reviews': 645,
          'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3d/Charyn_Canyon.jpg/800px-Charyn_Canyon.jpg',
          'category': 'Nature',
          'duration': 'Full day',
          'maxGuests': 25,
          'availableTimes': ['07:00', '08:00'],
        },
        {
          'name': 'Medeo Skating Rink',
          'location': 'Almaty, Kazakhstan',
          'description': 'World\'s highest skating rink',
          'price': 4500,
          'rating': 4.6,
          'reviews': 432,
          'image': 'https://upload.wikimedia.org/wikipedia/commons/thumb/8/8c/Medeu_stadium.jpg/800px-Medeu_stadium.jpg',
          'category': 'Sports',
          'duration': '2-3 hours',
          'maxGuests': 100,
          'availableTimes': ['10:00', '12:00', '14:00', '16:00', '18:00'],
        },
      ];

      int index = 0;
      for (var attraction in attractions) {
        await firestore.collection('attractions').add(attraction);
        index++;
        setState(() {
          _status = 'Загружено $index из ${attractions.length}';
        });
      }

      setState(() {
        _isLoading = false;
        _status = '✅ Успешно загружено ${attractions.length} достопримечательностей!';
      });

      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('✅ Успех!'),
            content: Text('Загружено ${attractions.length} достопримечательностей'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _status = '❌ Ошибка: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_upload, size: 80, color: Colors.blue),
            const SizedBox(height: 24),
            const Text(
              'Загрузка начальных данных',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              _status,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _isLoading ? null : _seedData,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Загрузить данные', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}