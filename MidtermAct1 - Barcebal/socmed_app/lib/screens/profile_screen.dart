import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  final String profileImage =
      "https://scontent.fmnl25-7.fna.fbcdn.net/v/t39.30808-1/611848408_1587099882302915_5910476859625831983_n.jpg?stp=dst-jpg_s100x100_tt6&_nc_cat=111&ccb=1-7&_nc_sid=e99d92&_nc_ohc=1RcO-V-QLbEQ7kNvwHZVqyT&_nc_oc=AdlqPuoBFmFinPvuC2Mn8SuLgTTrVkt7uRofpu2gytgYCmnFpIY8G8H2EA7VtxA9wn0&_nc_zt=24&_nc_ht=scontent.fmnl25-7.fna&_nc_gid=w7VIBtxG8HeeTWay-PcIng&oh=00_AfuKQC8T_Ii4AdCDr_-LzBPl4K_DBCHAH844p0Ff7oTBMg&oe=69A2D007";
  final String username = "@tan.j_b";
  final String bio = "Miss ko na baby ko!";

  final int postsCount = 120;
  final String followersCount = "12.5K";
  final int followingCount = 345;

  void _openMedia(String url) {
    print("Open media: $url"); // Placeholder for full-screen
  }

  @override
  Widget build(BuildContext context) {
    final List<String> postImages = [
      "https://th.bing.com/th/id/OIP.OGpQuiR3xTvD74uf0J-BEQHaDv?w=315&h=176&c=7&r=0&o=7&pid=1.7&rm=3/300x300?text=Post+1",
      "https://th.bing.com/th/id/OIP.qA3aq6RB5a6pkUFyQfjrrgHaEo?w=260&h=180&c=7&r=0&o=7&pid=1.7&rm=3/300x300?text=Post+2",
      "https://th.bing.com/th/id/OIP.y-7p-XCi7VIlF-bm7ryKugHaEK?w=271&h=180&c=7&r=0&o=7&pid=1.7&rm=3/300x300?text=Post+3",
    ];

    // Dark-themed stories
    final List<String> stories = [
      "https://via.placeholder.com/80x80?text=Story+1",
      "https://via.placeholder.com/80x80?text=Story+2",
      "https://via.placeholder.com/80x80?text=Story+3",
      "https://via.placeholder.com/80x80?text=Story+4",
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ---------- Top Section ----------
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => _openMedia(profileImage),
                      child: CircleAvatar(
                        radius: 48,
                        backgroundImage: NetworkImage(profileImage),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => print("Username clicked"),
                            child: Text(
                              username,
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            bio,
                            style: const TextStyle(
                                fontSize: 14, color: Colors.grey),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _countColumn("Posts", postsCount.toString()),
                              _countColumn("Followers", followersCount),
                              _countColumn("Following", followingCount.toString()),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // ---------- Middle Section ----------
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey[850],
                        ),
                        child: const Text(
                          "Edit Profile",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(12),
                        backgroundColor: Colors.grey[850],
                      ),
                      child:
                      const Icon(Icons.settings_outlined, color: Colors.white),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // ---------- Stories Row ----------
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: stories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () => _openMedia(stories[index]),
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: const LinearGradient(
                                    colors: [Colors.pink, Colors.orange],
                                  ),
                                ),
                                child: CircleAvatar(
                                  radius: 36,
                                  backgroundImage: NetworkImage(stories[index]),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                "User ${index + 1}",
                                style: const TextStyle(
                                    fontSize: 12, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 24),

                // ---------- Posts Grid ----------
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: postImages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4,
                    mainAxisSpacing: 4,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => _openMedia(postImages[index]),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: Image.network(
                          postImages[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _countColumn(String label, String count) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}