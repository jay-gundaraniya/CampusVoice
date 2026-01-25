import 'package:cloud_firestore/cloud_firestore.dart';

class BlogService {
  final CollectionReference blogs =
      FirebaseFirestore.instance.collection('blogs');

  // CREATE BLOG
  Future<void> addBlog({
    required String title,
    required String category,
    required String content,
    required String userId,
    required String authorName,
  }) async {
    await blogs.add({
      'title': title,
      'category': category,
      'content': content,
      'userId': userId,
      'authorName': authorName,
      'createdAt': Timestamp.now(),
    });
  }

  // ALL BLOGS
  Stream<QuerySnapshot> getAllBlogs() {
    return blogs.orderBy('createdAt', descending: true).snapshots();
  }

  // USER BLOGS
  Stream<QuerySnapshot> getMyBlogs(String userId) {
    return blogs.where('userId', isEqualTo: userId).snapshots();
  }

  // UPDATE
  Future<void> updateBlog(
      String id, String title, String category, String content) async {
    await blogs.doc(id).update({
      'title': title,
      'category': category,
      'content': content,
    });
  }

  // DELETE
  Future<void> deleteBlog(String id) async {
    await blogs.doc(id).delete();
  }
}
