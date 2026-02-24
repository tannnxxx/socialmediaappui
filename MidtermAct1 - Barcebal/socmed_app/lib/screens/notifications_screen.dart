import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> sampleNotifications = const [
    {
      "name": "Alan Dizon",
      "avatar": "https://via.placeholder.com/150/FF5733/FFFFFF?text=A",
      "action": "liked your post",
      "time": "2h ago"
    },
    {
      "name": "Kayle Galanto",
      "avatar": "https://via.placeholder.com/150/33C1FF/FFFFFF?text=K",
      "action": "commented: Nice photo!",
      "time": "3h ago"
    },
    {
      "name": "Alan Dizon",
      "avatar": "https://via.placeholder.com/150/FF5733/FFFFFF?text=A",
      "action": "started following you",
      "time": "5h ago"
    },
    {
      "name": "Kayle Galanto",
      "avatar": "https://via.placeholder.com/150/33C1FF/FFFFFF?text=K",
      "action": "liked your video",
      "time": "6h ago"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[900], // Dark background for the screen
      child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: sampleNotifications.length,
        itemBuilder: (context, index) {
          final notification = sampleNotifications[index];
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[800], // Darker card background
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(notification["avatar"]!),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 14, color: Colors.white70),
                      children: [
                        TextSpan(
                          text: notification["name"],
                          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const TextSpan(text: " "),
                        TextSpan(text: notification["action"]),
                      ],
                    ),
                  ),
                ),
                Text(
                  notification["time"]!,
                  style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}