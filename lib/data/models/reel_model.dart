class ReelModel {
  final String id;
  final String videoUrl;
  final String thumbnailUrl;
  final String username;
  final String userAvatar;
  final String caption;
  final int likes;
  final int comments;
  final int shares;
  final bool isLiked;
  final bool isFollowing;
  final String audioName;
  final DateTime createdAt;

  const ReelModel({
    required this.id,
    required this.videoUrl,
    required this.thumbnailUrl,
    required this.username,
    required this.userAvatar,
    required this.caption,
    required this.likes,
    required this.comments,
    required this.shares,
    this.isLiked = false,
    this.isFollowing = false,
    required this.audioName,
    required this.createdAt,
  });

  factory ReelModel.fromFirestore(Map<String, dynamic> d, String id) {
    return ReelModel(
      id: id,
      videoUrl: d['videoUrl'] ?? '',
      thumbnailUrl: d['thumbnailUrl'] ?? '',
      username: d['username'] ?? 'unknown',
      userAvatar: d['userAvatar'] ?? '',
      caption: d['caption'] ?? '',
      likes: d['likes'] ?? 0,
      comments: d['comments'] ?? 0,
      shares: d['shares'] ?? 0,
      isLiked: d['isLiked'] ?? false,
      isFollowing: d['isFollowing'] ?? false,
      audioName: d['audioName'] ?? 'Original Audio',
      createdAt: d['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  ReelModel copyWith({bool? isLiked, bool? isFollowing, int? likes}) =>
      ReelModel(
        id: id,
        videoUrl: videoUrl,
        thumbnailUrl: thumbnailUrl,
        username: username,
        userAvatar: userAvatar,
        caption: caption,
        likes: likes ?? this.likes,
        comments: comments,
        shares: shares,
        isLiked: isLiked ?? this.isLiked,
        isFollowing: isFollowing ?? this.isFollowing,
        audioName: audioName,
        createdAt: createdAt,
      );
}
