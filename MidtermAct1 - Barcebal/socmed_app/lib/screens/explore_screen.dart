import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<Map<String, String>> exploreItems = [
    {"type": "image", "url": "https://via.placeholder.com/300x400.png?text=Image+1"},
    {"type": "video", "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"type": "image", "url": "https://via.placeholder.com/300x500.png?text=Image+2"},
    {"type": "image", "url": "https://via.placeholder.com/300x350.png?text=Image+3"},
    {"type": "video", "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4"},
    {"type": "image", "url": "https://via.placeholder.com/300x450.png?text=Image+4"},
  ];

  final Map<int, VideoPlayerController> _videoControllers = {};

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < exploreItems.length; i++) {
      final item = exploreItems[i];
      if (item["type"] == "video") {
        final controller = VideoPlayerController.network(item["url"]!)
          ..initialize().then((_) => setState(() {}))
          ..setLooping(true)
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

  void _openMedia(BuildContext context, Map<String, String> item) {
    final type = item["type"] ?? "image";
    final url = item["url"] ?? "";

    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          backgroundColor: Colors.black,
          child: Stack(
            children: [
              Center(
                child: type == "image"
                    ? InteractiveViewer(
                  child: Image.network(url, fit: BoxFit.contain),
                )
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
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[900], // Dark background for explore screen
      padding: const EdgeInsets.all(8.0),
      child: GridView.builder(
        itemCount: exploreItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.7,
        ),
        itemBuilder: (context, index) {
          final item = exploreItems[index];
          Widget mediaWidget;

          if (item["type"] == "image") {
            mediaWidget = GestureDetector(
              onTap: () => _openMedia(context, item),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(item["url"]!, fit: BoxFit.cover),
              ),
            );
          } else {
            mediaWidget = GestureDetector(
              onTap: () => _openMedia(context, item),
              child: _videoControllers[index] != null && _videoControllers[index]!.value.isInitialized
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: _videoControllers[index]!.value.aspectRatio,
                  child: VideoPlayer(_videoControllers[index]!),
                ),
              )
                  : Container(
                height: 200,
                color: Colors.black,
                child: const Center(child: CircularProgressIndicator(color: Colors.white)),
              ),
            );
          }

          return mediaWidget;
        },
      ),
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