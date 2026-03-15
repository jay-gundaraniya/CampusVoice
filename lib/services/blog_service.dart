import 'package:cloud_firestore/cloud_firestore.dart';
import '../utils/profanity_checker.dart';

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
    String? imageUrl,
  }) async {
    await blogs.add({
      'title': title,
      'category': category,
      'content': content,
      'userId': userId,
      'authorName': authorName,
      'imageUrl': imageUrl ?? '',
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

  // COMMENTS
  Future<void> addComment(String blogId, String userId, String userName, String comment) async {
    if (ProfanityChecker.containsAbuse(comment)) {
      throw Exception('Inappropriate content detected. Comment blocked.');
    }
    await blogs.doc(blogId).collection('comments').add({
      'userId': userId,
      'userName': userName,
      'comment': comment,
      'createdAt': Timestamp.now(),
    });
  }

  Stream<QuerySnapshot> getComments(String blogId) {
    return blogs
        .doc(blogId)
        .collection('comments')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  // DELETE COMMENT
  Future<void> deleteComment(String blogId, String commentId) async {
    await blogs.doc(blogId).collection('comments').doc(commentId).delete();
  }
}
