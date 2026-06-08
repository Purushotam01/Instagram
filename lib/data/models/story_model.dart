class StoryModel {
  final String id;
  final String username;
  final String avatarUrl;
  final bool isSeen;
  final bool isOwn;

  const StoryModel({
    required this.id,
    required this.username,
    required this.avatarUrl,
    this.isSeen = false,
    this.isOwn = false,
  });
}
