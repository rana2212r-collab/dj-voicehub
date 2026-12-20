import 'package:flutter/material.dart';

void main() => runApp(const DJVoiceHub());

const purple = Color(0xFF8B5CF6);
const bg = Color(0xFF0D0B16);
const card = Color(0xFF1B1728);

class DJVoiceHub extends StatelessWidget {
  const DJVoiceHub({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'DJ VOICEHUB',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: purple, brightness: Brightness.dark),
      useMaterial3: true,
    ),
    home: const HubHome(),
  );
}

class HubHome extends StatefulWidget {
  const HubHome({super.key});
  @override
  State<HubHome> createState() => _HubHomeState();
}

class _HubHomeState extends State<HubHome> {
  int selected = 0;
  final rooms = const [
    ('বাংলা আড্ডা', 'বন্ধুদের সঙ্গে গল্প', '42', Color(0xFF7C3AED)),
    ('DJ Music Lounge', 'মিউজিক ও আড্ডা', '18', Color(0xFF0F766E)),
    ('Late Night Talk', 'নতুন বন্ধু তৈরি করো', '27', Color(0xFFBE185D)),
  ];

  void message(String text) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(text), behavior: SnackBarBehavior.floating),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Row(children: [
        Icon(Icons.graphic_eq, color: purple, size: 29),
        SizedBox(width: 8),
        Text('DJ VOICEHUB', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
      ]),
      actions: [
        IconButton(onPressed: () => message('নোটিফিকেশন শিগগিরই আসছে।'), icon: const Icon(Icons.notifications_none)),
        const SizedBox(width: 6),
      ],
    ),
    body: IndexedStack(index: selected, children: [
      _discover(),
      _calls(),
      _chats(),
      _profile(),
    ]),
    bottomNavigationBar: NavigationBar(
      backgroundColor: card,
      selectedIndex: selected,
      onDestinationSelected: (v) => setState(() => selected = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Discover'),
        NavigationDestination(icon: Icon(Icons.call_outlined), selectedIcon: Icon(Icons.call), label: 'Calls'),
        NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'Chats'),
        NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
      ],
    ),
  );

  Widget _discover() => ListView(
    padding: const EdgeInsets.all(18),
    children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(colors: [Color(0xFF6D28D9), Color(0xFF21143E)]),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('YOUR VOICE. YOUR WORLD.', style: TextStyle(fontSize: 12, letterSpacing: 2, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text('কথা বলো, বন্ধু বানাও, আনন্দ করো!', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => message('লাইভ রুম চালু করতে পরের ধাপে সার্ভার সংযোগ করা হবে।'),
            icon: const Icon(Icons.add),
            label: const Text('Create voice room'),
          ),
        ]),
      ),
      const SizedBox(height: 25),
      const Text('LIVE VOICE ROOMS', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, letterSpacing: 1)),
      const SizedBox(height: 12),
      ...rooms.map((r) => Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Container(width: 52, height: 52, decoration: BoxDecoration(color: r.$4, borderRadius: BorderRadius.circular(16)),
            child: const Icon(Icons.graphic_eq, size: 28)),
          const SizedBox(width: 13),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(r.$1, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(r.$2, style: const TextStyle(color: Colors.white60, fontSize: 12)),
            const SizedBox(height: 5),
            Text('● ${r.$3} listening', style: const TextStyle(color: Color(0xFF5EEAD4), fontSize: 11)),
          ])),
          FilledButton(onPressed: () => message('এটি এখন ডেমো রুম। লাইভ অডিও পরের ধাপে যুক্ত হবে।'), child: const Text('Join')),
        ]),
      )),
      const SizedBox(height: 8),
      const Text('একটি বিষয় মনে রাখো: এই প্রথম সংস্করণটি অ্যাপের ডিজাইন ডেমো। এখনো লাইভ কল বা চ্যাট সার্ভার যুক্ত হয়নি।',
        style: TextStyle(color: Colors.white54, height: 1.5)),
    ],
  );

  Widget _empty(IconData icon, String title, String body, String action, VoidCallback onTap) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        CircleAvatar(radius: 38, backgroundColor: purple.withOpacity(.2), child: Icon(icon, color: purple, size: 36)),
        const SizedBox(height: 18),
        Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(body, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60, height: 1.5)),
        const SizedBox(height: 20),
        FilledButton(onPressed: onTap, child: Text(action)),
      ]),
    ),
  );

  Widget _calls() => _empty(Icons.call, 'Private Voice Calls',
    'বন্ধুর সঙ্গে একান্তে কথা বলার সুবিধা এখানে থাকবে।', 'পরের ধাপ', () => message('পরের ধাপে WebRTC কল যুক্ত হবে।'));

  Widget _chats() => _empty(Icons.chat, 'Your Chats',
    'ব্যক্তিগত ও রুমের মেসেজ এখানে দেখা যাবে।', 'পরের ধাপ', () => message('পরের ধাপে চ্যাট সার্ভার যুক্ত হবে।'));

  Widget _profile() => _empty(Icons.person, 'My Profile',
    'তোমার নাম, ছবি ও পরিচিতি এখানে থাকবে।', 'পরের ধাপ', () => message('পরের ধাপে অ্যাকাউন্ট তৈরি যুক্ত হবে।'));
}
