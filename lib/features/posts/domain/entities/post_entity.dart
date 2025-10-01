class PostEntity{
  final String id;
  final String userId;
  final String title;
  final String content;

  PostEntity({
    required this.id,
    required this.title,
    required this.content,
    required this.userId
  });
}