import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({Key? key}) : super(key: key);

  final List<String> servers = const [
    "Server 1",
    "Server 2",
    "Server 3",
    "Server 4",
    "Server 5",
  ];

  final List<String> members = const [
    "Alan Dizon",
    "Jonel Levy",
    "Richmond Abarico",
    "Kiph Paganpan",
    "Kayle Galanto",
    "Jeffrey Gorres",
    "JC Langgoy",
  ];

  final List<Map<String, String>> sampleChats = const [
    {"sender": "Alan Dizon", "message": "What's Up my N?", "time": "10:01 AM"},
    {"sender": "Jonel Levy", "message": "All good! Just checking out the new feed.", "time": "10:03 AM"},
    {"sender": "Richmond Abarico", "message": "Did you see the latest video post?", "time": "10:05 AM"},
    {"sender": "Kiph Paganpan", "message": "Yes! It looks amazing.", "time": "10:07 AM"},
    {"sender": "Kayle Galanto", "message": "I’m sharing some memes later 😎", "time": "10:10 AM"},
    {"sender": "Jeffrey Gorres", "message": "Pre Rg mamaya", "time": "10:20 AM"},
    {"sender": "JC Langgoy", "message": "On na pre tagal mo", "time": "10:40 AM"},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Row(
        children: [
          // Sidebar: Discord style servers and members
          Container(
            width: 140,
            color: Colors.grey[900],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    "Servers",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: servers.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        dense: true,
                        leading: CircleAvatar(
                          backgroundColor: Colors.blueGrey,
                          child: Text(servers[index][0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(
                          servers[index],
                          style: const TextStyle(color: Colors.white70),
                        ),
                        onTap: () {},
                      );
                    },
                  ),
                ),
                const Divider(color: Colors.grey, height: 1),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Members",
                    style: TextStyle(
                      color: Colors.grey[400],
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: members.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        dense: true,
                        leading: CircleAvatar(
                          backgroundColor: Colors.green,
                          child: Text(members[index][0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(
                          members[index],
                          style: const TextStyle(color: Colors.white70),
                        ),
                        onTap: () {},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Chat area with dark theme
          Expanded(
            child: Container(
              color: Colors.grey[850],
              child: Column(
                children: [
                  // Chat header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      border: Border(bottom: BorderSide(color: Colors.grey.shade700)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "General Chat",
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        Icon(Icons.info_outline, color: Colors.white70),
                      ],
                    ),
                  ),
                  // Chat messages
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: sampleChats.length,
                      itemBuilder: (context, index) {
                        final chat = sampleChats[index];
                        final isMe = chat["sender"] == "Thristan Jay Barcebal"; // current user example
                        return Align(
                          alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.all(10),
                            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.6),
                            decoration: BoxDecoration(
                              color: isMe ? Colors.blueAccent : Colors.grey[700],
                              borderRadius: BorderRadius.only(
                                topLeft: const Radius.circular(12),
                                topRight: const Radius.circular(12),
                                bottomLeft: Radius.circular(isMe ? 12 : 0),
                                bottomRight: Radius.circular(isMe ? 0 : 12),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  chat["sender"]!,
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isMe ? Colors.white : Colors.white70),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  chat["message"]!,
                                  style: TextStyle(color: isMe ? Colors.white : Colors.white70),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  chat["time"]!,
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: isMe ? Colors.white70 : Colors.white60),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Message input
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    color: Colors.grey[900],
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.grey[800],
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.shade700),
                            ),
                            child: const Text(
                              "Type a message...",
                              style: TextStyle(color: Colors.white70),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.send, color: Colors.blueAccent),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}