import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> story = const [
    {"ismi": "Your Story", "rasm": "assets/img_1.png"},
    {"ismi": "karenne", "rasm": "assets/img_2.png"},
    {"ismi": "karenne", "rasm": "assets/img_2.png"},
    {"ismi": "zackjohn", "rasm": "assets/img_3.png"},
    {"ismi": "zackjohn", "rasm": "assets/img_3.png"},
    {"ismi": "lisa_m", "rasm": "assets/img_4.png"},
    {"ismi": "mike_22", "rasm": "assets/img_5.png"},
    {"ismi": "mike_22", "rasm": "assets/img_5.png"},
    {"ismi": "mike_22", "rasm": "assets/img_5.png"},
  ];

  final List<Map<String, dynamic>> posts = const [
    {
      "username": "joshual",
      "location": "Tokyo, Japan",
      "profilePic": "assets/img_3.png",
      "postImage": "assets/posts.png",
      "likes": "44,686",
      "caption": "The game in Japan was amazing and I want to share some photos",
      "likedBy": "craig_love",
    },
    {
      "username": "joshual",
      "location": "Tokyo, Japan",
      "profilePic": "assets/img_3.png",
      "postImage": "assets/posts.png",
      "likes": "44,686",
      "caption": "The game in Japan was amazing and I want to share some photos",
      "likedBy": "craig_love",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            pinned: true,
            floating: true,
            snap: true,
            title: const Text(
              "Instagram",
              style: TextStyle(
                color: Colors.black,
                fontFamily: 'Billabong',
                fontSize: 28,
              ),
            ),
            centerTitle: true,
            leading: const Icon(Icons.camera_alt_outlined, color: Colors.black),
            actions: [
              IconButton(
                icon: const Icon(Icons.live_tv, color: Colors.black),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.send_outlined, color: Colors.black),
                onPressed: () {},
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 105,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                itemCount: story.length,
                itemBuilder: (context, index) {
                  final item = story[index];
                  return _buildStoryItem(item["ismi"]!, item["rasm"]!);
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: Divider(thickness: 1, height: 1),
          ),

          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final post = posts[index];
                return _buildPost(post);
              },
              childCount: posts.length,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryItem(String ism, String rasm) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Colors.purple, Colors.orange],
              ),
            ),
            padding: const EdgeInsets.all(3),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage: AssetImage(rasm),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            ism,
            style: const TextStyle(fontSize: 11),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildPost(Map<String, dynamic> post) {
    return Column(
      children: [
        ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage(post["profilePic"]),
          ),
          title: Text(
            post["username"],
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(post["location"]),
          trailing: const Icon(Icons.more_horiz),
        ),

        Image.asset(
          post["postImage"],
          width: double.infinity,
          height: 350,
          fit: BoxFit.cover,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
              IconButton(icon: const Icon(Icons.mode_comment_outlined), onPressed: () {}),
              IconButton(icon: const Icon(Icons.send_outlined), onPressed: () {}),
              const Spacer(),
              IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            "Liked by ${post["likedBy"]} and ${post["likes"]} others",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "${post["username"]} ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: post["caption"]),
              ],
            ),
          ),
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}