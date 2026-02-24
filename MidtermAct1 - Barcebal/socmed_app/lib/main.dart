import 'package:flutter/material.dart';
import 'screens/feed_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const InstaDiscordApp());
}

class InstaDiscordApp extends StatefulWidget {
  const InstaDiscordApp({Key? key}) : super(key: key);

  @override
  State<InstaDiscordApp> createState() => _InstaDiscordAppState();
}

class _InstaDiscordAppState extends State<InstaDiscordApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    FeedScreen(),
    ChatScreen(),
    NotificationsScreen(),
    ExploreScreen(),
    ProfileScreen(),
  ];

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.chat_bubble_outline,
    Icons.notifications_none,
    Icons.explore_outlined,
    Icons.person_outline,
  ];

  final List<String> _labels = [
    "Feed",
    "Chat",
    "Notifications",
    "Explore",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Row(
          children: [
            // Sidebar
            Container(
              width: 100,
              color: Colors.grey[900],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  for (int i = 0; i < _icons.length; i++)
                    GestureDetector(
                      onTap: () => setState(() {
                        _selectedIndex = i;
                      }),
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _selectedIndex == i ? Colors.blueAccent : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Icon(_icons[i],
                                color: _selectedIndex == i ? Colors.white : Colors.grey[400],
                                size: 28),
                            const SizedBox(height: 4),
                            Text(
                              _labels[i],
                              style: TextStyle(
                                  fontSize: 12,
                                  color: _selectedIndex == i ? Colors.white : Colors.grey[400]),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Main screen
            Expanded(child: _screens[_selectedIndex]),
          ],
        ),
      ),
    );
  }
}