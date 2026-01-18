import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // 🔹 LOGOUT CONFIRMATION DIALOG
  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              // 🔐 CLEAR SESSION
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();

              // 🔐 FIREBASE LOGOUT
              await FirebaseAuth.instance.signOut();

              // 🔁 NAVIGATE TO LOGIN & CLEAR STACK
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),

      // 🔹 APP BAR WITH LOGOUT ICON
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.logout, color: Colors.red),
          onPressed: () => _showLogoutDialog(context),
        ),
        title: const Text(
          'CampusVoice',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      // 🔹 DASHBOARD CONTENT
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _postCard(
              category: 'Study Tips',
              title: 'Effective Study Techniques for Exams',
              author: 'Very Long Author Name That Will Overflow',
              readTime: '5 min',
              likes: '120',
              comments: '24',
            ),
            const SizedBox(height: 20),
            _postCard(
              category: 'Campus Life',
              title: 'Why Group Study Is Important',
              author: 'Alex Brown',
              readTime: '4 min',
              likes: '89',
              comments: '15',
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 POST CARD WIDGET
  static Widget _postCard({
    required String category,
    required String title,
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category Tag
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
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

            // Title
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            // Footer (ellipsis handled)
            Row(
              children: [
                const Icon(Icons.person_outline, size: 16),
                const SizedBox(width: 4),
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
    );
  }
}
