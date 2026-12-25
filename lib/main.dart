
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Caption Master',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A2B),
      appBar: AppBar(
        title: const Text('AI Caption Master'),
        backgroundColor: const Color(0xFF10105A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.movie_creation_rounded,
              size: 85,
              color: Colors.cyanAccent,
            ),
            const SizedBox(height: 20),
            const Text(
              'AI Caption Master',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text('Auto Text • Emoji • Font • Sound Effect'),
            const SizedBox(height: 35),
            SizedBox(
              width: double.infinity,
              height: 75,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const NewProjectPage(),
                    ),
                  );
                },
                child: const Text(
                  'New Project • নতুন প্রজেক্ট',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NewProjectPage extends StatelessWidget {
  const NewProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Project')),
      body: const Center(
        child: Text(
          'আপনার ভিডিও নির্বাচন করুন',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
