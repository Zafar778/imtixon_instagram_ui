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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int bottomIndex = 0;

  final List<Map<String, String>> story = const [
    {"ismi": "Your Story", "rasm": "assets/img.png"},
    {"ismi": "karenne", "rasm": "assets/img_1.png"},
    {"ismi": "karenne", "rasm": "assets/img_2.png"},
    {"ismi": "zackjohn", "rasm": "assets/img_3.png"},
    {"ismi": "lisa_m", "rasm": "assets/img_4.png"},
    {"ismi": "mike_22", "rasm": "assets/img_5.png"},
    {"ismi": "mike_22", "rasm": "assets/img_2.png"},
  ];

  final List<Map<String, dynamic>> posts = const [
    {
      "username": "joshual",
      "location": "Tokyo, Japan",
      "profilePic": "assets/img_3.png",
      "postImage": "assets/img_6.png",
      "likes": "44,686",
      "caption":
          "The game in Japan was amazing and I want to share some photos",
      "likedBy": "craig_love",
    },
    {
      "username": "mike_22",
      "location": "Tokyo, Japan",
      "profilePic": "assets/img_4.png",
      "postImage": "assets/img_6.png",
      "likes": "12,000",
      "caption": "It was a great day in Japan today",
      "likedBy": "johndoe",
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
            actions: const [
              Icon(Icons.live_tv, color: Colors.black),
              SizedBox(width: 10),
              Icon(Icons.send_outlined, color: Colors.black),
              SizedBox(width: 10),
            ],
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                itemCount: story.length,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.purple, Colors.orange],
                          ),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: CircleAvatar(
                          backgroundImage: AssetImage(story[index]["rasm"]!),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        story[index]["ismi"]!,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: Divider(height: 1, thickness: 1)),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              var post = posts[index];
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.favorite_border),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.mode_comment_outlined),
                          onPressed: () {},
                        ),
                        IconButton(
                          icon: const Icon(Icons.send_outlined),
                          onPressed: () {},
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(Icons.bookmark_border),
                          onPressed: () {},
                        ),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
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
            }, childCount: posts.length),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        onTap: (index) {
          setState(() {
            bottomIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search_outlined), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 12,
              backgroundImage: AssetImage('assets/img.png'),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
