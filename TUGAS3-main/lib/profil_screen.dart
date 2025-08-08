import 'package:flutter/material.dart';
import 'package:tugas3/profil_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Page',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int likeCount = 0;

  void _incrementLike() {
    setState(() {
      likeCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Mahasiswa')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/Profil.jpg'),
            ),
            const SizedBox(height: 10),
            const Text(
              'MIFTAQUL ZANAH',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text('NIM: 220102018', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            IconButton(
              icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 24, 10, 214), size: 32),
              onPressed: _incrementLike,
            ),
            Text('$likeCount', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
