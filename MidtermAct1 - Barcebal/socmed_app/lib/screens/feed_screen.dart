import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const InstaDiscordApp());
}

class InstaDiscordApp extends StatelessWidget {
  const InstaDiscordApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.blueAccent,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<String> menuItems = [
    "Feed",
    "Chat",
    "Notifications",
    "Explore",
    "Profile",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 120,
            color: Colors.grey[900],
            child: Column(
              children: [
                const SizedBox(height: 20),
                for (int i = 0; i < menuItems.length; i++)
                  _sidebarButton(menuItems[i], i == selectedIndex, i),
              ],
            ),
          ),
          // Main content
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: const [
                FeedScreen(),
                Center(child: Text("Chat Screen (UI Only)", style: TextStyle(color: Colors.white))),
                Center(child: Text("Notifications Screen (UI Only)", style: TextStyle(color: Colors.white))),
                Center(child: Text("Explore Screen (UI Only)", style: TextStyle(color: Colors.white))),
                Center(child: Text("Profile Screen (UI Only)", style: TextStyle(color: Colors.white))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sidebarButton(String title, bool selected, int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.blueAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: RotatedBox(
          quarterTurns: -1,
          child: Text(
            title,
            style: TextStyle(
              color: selected ? Colors.white : Colors.grey[400],
              fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class FeedScreen extends StatefulWidget {
  const FeedScreen({Key? key}) : super(key: key);

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final List<Map<String, dynamic>> feedPosts = [
    {
      "type": "image",
      "url": "https://th.bing.com/th/id/OIP.5bXkkqSsPNZXhQPVj20vngHaFj?w=221&h=180&c=7&r=0&o=7&pid=1.7&rm=3",
      "caption": "Let's Learn Flutter and Python Codes",
      "likes": "3k+",
      "comments": "200+",
      "shares": "550"
    },
    {
      "type": "video",
      "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
      "caption": "Video post #2",
      "likes": "2.5k+",
      "comments": "150+",
      "shares": "300"
    },
    {
      "type": "image",
      "url": "https://th.bing.com/th/id/OIP.Q28tFPeM2BR1pMV2Cp-9kQHaEr?w=247&h=180&c=7&r=0&o=7&pid=1.7&rm=3",
      "caption": "Let's Support the Teams in this incoming M7 World Championship",
      "likes": "4k+",
      "comments": "320+",
      "shares": "700"
    },
  ];

  final Map<int, VideoPlayerController> _videoControllers = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < feedPosts.length; i++) {
      final post = feedPosts[i];
      if (post["type"] == "video") {
        final controller = VideoPlayerController.network(post["url"]!)
          ..setLooping(true)
          ..setVolume(0.0)
          ..initialize().then((_) => setState(() {}))
          ..play();
        _videoControllers[i] = controller;
      }
    }
  }

  @override
  void dispose() {
    for (final controller in _videoControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _openMedia(BuildContext context, Map<String, dynamic> post) {
    final type = post["type"] ?? "image";
    final url = post["url"] ?? "";

    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Center(
              child: type == "image"
                  ? InteractiveViewer(child: Image.network(url, fit: BoxFit.contain))
                  : VideoPlayerDialog(videoUrl: url),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 30),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: feedPosts.length,
      itemBuilder: (context, index) {
        final post = feedPosts[index];
        Widget mediaWidget;

        if (post["type"] == "image") {
          mediaWidget = GestureDetector(
            onTap: () => _openMedia(context, post),
            child: Image.network(post["url"]!, width: double.infinity, fit: BoxFit.cover),
          );
        } else {
          mediaWidget = GestureDetector(
            onTap: () => _openMedia(context, post),
            child: _videoControllers[index] != null && _videoControllers[index]!.value.isInitialized
                ? AspectRatio(
              aspectRatio: _videoControllers[index]!.value.aspectRatio,
              child: VideoPlayer(_videoControllers[index]!),
            )
                : Container(
              color: Colors.black,
              height: 200,
              child: const Center(child: CircularProgressIndicator(color: Colors.white)),
            ),
          );
        }

        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.grey[850],
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(15)), child: mediaWidget),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(post["caption"] ?? "", style: const TextStyle(fontSize: 14, color: Colors.white)),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        _statItem(Icons.favorite_border, post["likes"]),
                        const SizedBox(width: 16),
                        _statItem(Icons.comment, post["comments"]),
                        const SizedBox(width: 16),
                        _statItem(Icons.share, post["shares"]),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _statItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey[400]),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.grey[400], fontSize: 13)),
      ],
    );
  }
}

class VideoPlayerDialog extends StatefulWidget {
  final String? videoUrl;
  const VideoPlayerDialog({Key? key, this.videoUrl}) : super(key: key);

  @override
  State<VideoPlayerDialog> createState() => _VideoPlayerDialogState();
}

class _VideoPlayerDialogState extends State<VideoPlayerDialog> {
  late VideoPlayerController _controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    if (widget.videoUrl != null && widget.videoUrl!.isNotEmpty) {
      _controller = VideoPlayerController.network(widget.videoUrl!)
        ..initialize().then((_) {
          setState(() {
            _initialized = true;
            _controller.play();
            _controller.setLooping(true);
          });
        });
    }
  }

  @override
  void dispose() {
    if (_initialized) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        color: Colors.black,
        child: Center(
          child: _initialized
              ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller))
              : const CircularProgressIndicator(color: Colors.white),
        ),
      ),
    );
  }
}