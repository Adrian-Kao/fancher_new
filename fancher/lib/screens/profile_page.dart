import 'package:flutter/material.dart';

/// Profile page showing user information.
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final List<Map<String, String>> samplePosts = const [
    {
      'user': 'BLINK_Taiwan',
      'date': '2024/2/28',
      'content': '今天終於收到演唱會的票了！超期待 3/15 的 BLACKPINK 演唱會！有人要一起去嗎？',
      'image': 'https://images.unsplash.com/photo-1508609349937-5ec4ae374eb2?auto=format&fit=crop&w=800&q=60',
    },
    {
      'user': 'ARMY_123',
      'date': '2024/2/27',
      'content': 'BTS 最新專輯真的超好聽，一直循環播放中～',
      'image': 'https://images.unsplash.com/photo-1444824775686-4185f172c44b?auto=format&fit=crop&w=800&q=60',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTabController(
        length: 3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Text(
                '我的',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            // Profile card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const CircleAvatar(
                            radius: 32,
                            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=800&q=60'),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  '追星小天使',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  '@starchaser_tw',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                SizedBox(height: 4),
                                Text('🎤 K‑pop 追星族 | ❤️ BLACKPINK | 💚 NCT | ✨ 演唱會狂熱者'),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings),
                            onPressed: () {},
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem('2', '貼文'),
                          _buildStatItem('1,024', '粉絲'),
                          _buildStatItem('328', '追蹤中'),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const Text('編輯個人資料'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Tab bar
            const TabBar(
              indicatorColor: Colors.purple,
              labelColor: Colors.purple,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: '貼文'),
                Tab(text: '喜歡'),
                Tab(text: '收藏'),
              ],
            ),
            // Tab views
            Expanded(
              child: TabBarView(
                children: [
                  // Posts tab
                  ListView.builder(
                    itemCount: samplePosts.length,
                    itemBuilder: (context, index) {
                      final post = samplePosts[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              leading: const CircleAvatar(
                                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=800&q=60'),
                              ),
                              title: Text(post['user']!),
                              subtitle: Text(post['date']!),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text(post['content']!),
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(16),
                                bottomRight: Radius.circular(16),
                              ),
                              child: Image.network(
                                post['image']!,
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  // Likes tab
                  const Center(child: Text('暫無喜歡的貼文')),
                  // Collections tab
                  const Center(child: Text('暫無收藏的貼文')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}
