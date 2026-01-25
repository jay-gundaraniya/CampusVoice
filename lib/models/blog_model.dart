class Blog {
  final String id;
  final String title;
  final String category;
  final String content;
  final String userId;
  final DateTime createdAt;

  Blog({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.userId,
    required this.createdAt,
  });

  factory Blog.fromMap(String id, Map<String, dynamic> data) {
    return Blog(
      id: id,
      title: data['title'],
      category: data['category'],
      content: data['content'],
      userId: data['userId'],
      createdAt: data['createdAt'].toDate(),
    );
  }
}
