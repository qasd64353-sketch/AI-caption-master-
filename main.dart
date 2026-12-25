import 'package:flutter/material.dart';

void main() => runApp(const CaptionMasterApp());

class CaptionMasterApp extends StatelessWidget {
  const CaptionMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Caption Master',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF050A2B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B35FF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF080D3A),
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded),
          onPressed: () => _message(context, 'মেনু পরবর্তী ধাপে যুক্ত হবে'),
        ),
        title: const Text('AI Caption Master',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => _message(context, 'সেটিংস পরবর্তী ধাপে যুক্ত হবে'),
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF10105A), Color(0xFF050A2B), Color(0xFF170044)],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
            children: [
              const SizedBox(height: 8),
              const Icon(Icons.movie_creation_rounded,
                  size: 76, color: Color(0xFF45D8FF)),
              const SizedBox(height: 10),
              const Text(
                'AI Caption Master',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 29,
                  fontWeight: FontWeight.w900,
                  letterSpacing: .2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Auto Text • Emoji • Font • Sound Effect',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFFB9C8FF), fontSize: 13),
              ),
              const SizedBox(height: 12),
              const Text(
                'আপনার ভিডিওকে করুন আরও আকর্ষণীয় ✨',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 112,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF9C19FF), Color(0xFF087CFF)],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFF38E6FF), width: 2),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x664C35FF),
                        blurRadius: 22,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(28),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const NewProjectPage(),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.video_call_rounded, size: 46),
                          SizedBox(width: 14),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('New Project',
                                  style: TextStyle(
                                      fontSize: 25,
                                      fontWeight: FontWeight.w900)),
                              Text('নতুন প্রজেক্ট',
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                            ],
                          ),
                          SizedBox(width: 14),
                          Icon(Icons.arrow_circle_right_rounded, size: 36),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: .92,
                children: [
                  _FeatureTile(icon: Icons.text_fields, title: 'Text Style',
                      subtitle: 'টেক্সট স্টাইল',
                      onTap: () => _message(context, 'টেক্সট স্টাইল পরবর্তী ধাপে যুক্ত হবে')),
                  _FeatureTile(icon: Icons.emoji_emotions, title: 'Emoji',
                      subtitle: 'ইমোজি',
                      onTap: () => _message(context, 'ইমোজি পরবর্তী ধাপে যুক্ত হবে')),
                  _FeatureTile(icon: Icons.music_note, title: 'Sound Effect',
                      subtitle: 'সাউন্ড ইফেক্ট',
                      onTap: () => _message(context, 'সাউন্ড ইফেক্ট পরবর্তী ধাপে যুক্ত হবে')),
                  _FeatureTile(icon: Icons.palette, title: 'Font Library',
                      subtitle: 'ফন্ট লাইব্রেরি',
                      onTap: () => _message(context, 'ফন্ট লাইব্রেরি পরবর্তী ধাপে যুক্ত হবে')),
                  _FeatureTile(icon: Icons.auto_awesome, title: 'Templates',
                      subtitle: 'টেমপ্লেট',
                      onTap: () => _message(context, 'টেমপ্লেট পরবর্তী ধাপে যুক্ত হবে')),
                  _FeatureTile(icon: Icons.folder, title: 'My Projects',
                      subtitle: 'আমার প্রজেক্ট',
                      onTap: () => _message(context, 'আমার প্রজেক্ট পরবর্তী ধাপে যুক্ত হবে')),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF111A55),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF5534D9)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lightbulb_rounded,
                        color: Color(0xFFFFD83D), size: 34),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'টিপস: ভিডিও আপলোড করুন, এরপর স্বয়ংক্রিয় ক্যাপশন তৈরির সুবিধা ব্যবহার করুন।',
                        style: TextStyle(fontSize: 14, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Create • Edit • Share',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFFFD83D),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF171B59),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF6335D9)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 34, color: const Color(0xFF56DFFF)),
              const SizedBox(height: 9),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 3),
              Text(subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.white70)),
            ],
          ),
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
      appBar: AppBar(title: const Text('New Project • নতুন প্রজেক্ট')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.video_library_rounded,
                  size: 76, color: Color(0xFF55DFFF)),
              const SizedBox(height: 18),
              const Text(
                'আপনার ভিডিও নির্বাচন করুন',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'এই প্রাথমিক সংস্করণে ভিডিও বাছাই ও AI ক্যাপশন প্রক্রিয়া এখনো যুক্ত হয়নি। পরবর্তী ধাপে এটি যোগ করা হবে।',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, height: 1.5),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: () => _message(
                    context, 'ভিডিও আপলোড ফিচার পরবর্তী ধাপে যুক্ত হবে'),
                icon: const Icon(Icons.upload_file_rounded),
                label: const Text('ভিডিও নির্বাচন করুন'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}
