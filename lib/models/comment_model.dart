import 'package:cloud_firestore/cloud_firestore.dart';

class Comment {
  final String id;
  final String blogId;
  final String userId;
  final String userName;
  final String comment;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.blogId,
    required this.userId,
    required this.userName,
    required this.comment,
    required this.createdAt,
  });

  factory Comment.fromMap(String id, Map<String, dynamic> data) {
    return Comment(
      id: id,
      blogId: data['blogId'] ?? '',
      userId: data['userId'] ?? '',
      userName: data['userName'] ?? 'Anonymous',
      comment: data['comment'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'blogId': blogId,
      'userId': userId,
      'userName': userName,
      'comment': comment,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
