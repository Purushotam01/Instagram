class PostModel {
  final String id;
  final String imageUrl;
  final String username;
  final String userAvatar;
  final String caption;
  final int likes;
  final int comments;
  final bool isLiked;
  final bool isSaved;
  final DateTime createdAt;

  const PostModel({
    required this.id,
    required this.imageUrl,
    required this.username,
    required this.userAvatar,
    required this.caption,
    required this.likes,
    required this.comments,
    this.isLiked = false,
    this.isSaved = false,
    required this.createdAt,
  });

  factory PostModel.fromFirestore(Map<String, dynamic> d, String id) =>
      PostModel(
        id: id,
        imageUrl: d['imageUrl'] ?? '',
        username: d['username'] ?? 'unknown',
        userAvatar: d['userAvatar'] ?? '',
        caption: d['caption'] ?? '',
        likes: d['likes'] ?? 0,
        comments: d['comments'] ?? 0,
        isLiked: d['isLiked'] ?? false,
        isSaved: d['isSaved'] ?? false,
        createdAt: d['createdAt']?.toDate() ?? DateTime.now(),
      );

  PostModel copyWith({bool? isLiked, bool? isSaved, int? likes}) => PostModel(
        id: id,
        imageUrl: imageUrl,
        username: username,
        userAvatar: userAvatar,
        caption: caption,
        comments: comments,
        likes: likes ?? this.likes,
        isLiked: isLiked ?? this.isLiked,
        isSaved: isSaved ?? this.isSaved,
        createdAt: createdAt,
      );
}
