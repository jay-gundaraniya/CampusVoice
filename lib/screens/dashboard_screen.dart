import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),

      // 🔹 TOP APP BAR
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'CampusVoice',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.blue),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_outline, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search),
                  hintText: 'Search posts...',
                  border: InputBorder.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 CATEGORY FILTERS
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _categoryChip('All', true),
                  _categoryChip('Study Tips', false),
                  _categoryChip('Career', false),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 POST CARD 1
            _postCard(
              imageUrl:
                  'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f',
              category: 'Study Tips',
              title: 'Effective Study Techniques for Final Exams',
              description:
                  'Discover proven strategies to maximize your study time and improve retention...',
              author: 'Jessica Williams',
              readTime: '5 min read',
              likes: '142',
              comments: '28',
            ),

            const SizedBox(height: 20),

            // 🔹 POST CARD 2
            _postCard(
              imageUrl:
                  'https://images.unsplash.com/photo-1523580846011-d3a5bc25702b',
              category: 'Campus Life',
              title: 'How Group Study Improves Learning',
              description:
                  'Group discussions help students understand topics better and gain new perspectives...',
              author: 'Alex Brown',
              readTime: '4 min read',
              likes: '98',
              comments: '19',
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 CATEGORY CHIP WIDGET
  static Widget _categoryChip(String text, bool selected) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Chip(
        label: Text(text),
        backgroundColor:
            selected ? Colors.blue : Colors.grey.shade200,
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  // 🔹 POST CARD WIDGET
  static Widget _postCard({
    required String imageUrl,
    required String category,
    required String title,
    required String description,
    required String author,
    required String readTime,
    required String likes,
    required String comments,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // IMAGE
          ClipRRect(
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              imageUrl,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // CATEGORY TAG
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    category,
                    style: const TextStyle(color: Colors.blue),
                  ),
                ),

                const SizedBox(height: 10),

                // TITLE
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // DESCRIPTION
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade700),
                ),

                const SizedBox(height: 16),

                // FOOTER
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 16),
                    const SizedBox(width: 4),

                    // ✅ FIXED AUTHOR NAME WITH ELLIPSIS
                    Expanded(
                      child: Text(
                        author,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Icon(Icons.access_time, size: 16),
                    const SizedBox(width: 4),
                    Text(readTime, style: const TextStyle(fontSize: 13)),

                    const SizedBox(width: 10),

                    const Icon(Icons.favorite_border, size: 16),
                    const SizedBox(width: 4),
                    Text(likes, style: const TextStyle(fontSize: 13)),

                    const SizedBox(width: 10),

                    const Icon(Icons.comment_outlined, size: 16),
                    const SizedBox(width: 4),
                    Text(comments, style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
