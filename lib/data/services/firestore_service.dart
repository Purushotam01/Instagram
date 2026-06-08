import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:reel/data/models/reel_model.dart';
import 'package:reel/data/models/post_model.dart';
import 'package:reel/data/models/story_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  int _parseInt(dynamic val) {
    if (val is int) return val;
    if (val is String) return int.tryParse(val) ?? 0;
    return 0;
  }

  bool _parseBool(dynamic val) {
    if (val is bool) return val;
    if (val is String) return val.toLowerCase() == 'true';
    return false;
  }

  Future<List<ReelModel>> fetchReels() async {
    try {
      final snapshot = await _db.collection('reel').get();
      return snapshot.docs.map((doc) {
        final d = doc.data();

        return ReelModel(
          id: d['id']?.toString() ?? doc.id,
          videoUrl: d['videoUrl']?.toString() ?? '',
          thumbnailUrl: d['thumbnailUrl']?.toString() ?? '',
          username: d['username']?.toString() ?? '',
          userAvatar: d['userAvatar']?.toString() ?? '',
          caption: d['caption']?.toString() ?? '',
          likes: _parseInt(d['likes']),
          comments: _parseInt(d['comments']),
          shares: _parseInt(d['shares']),
          isLiked: _parseBool(d['isLiked']),
          isFollowing: _parseBool(d['isFollowing']),
          audioName: d['audioName']?.toString() ?? '',
          createdAt: d['createdAt'] is Timestamp
              ? (d['createdAt'] as Timestamp).toDate()
              : DateTime.now(),
        );
      }).toList();
    } catch (e) {
      debugPrint('Error fetching reels: $e');
      return [
        ReelModel(
          id: 'error',
          videoUrl: '',
          thumbnailUrl: 'https://via.placeholder.com/400x700.png?text=Error',
          username: 'System Error',
          userAvatar: 'https://i.pravatar.cc/150?img=12',
          caption: 'Could not load reels:\n\n$e',
          likes: 0,
          comments: 0,
          shares: 0,
          isLiked: false,
          isFollowing: false,
          audioName: 'Error Alert',
          createdAt: DateTime.now(),
        )
      ];
    }
  }

  Future<List<PostModel>> fetchPosts() async {
    try {
      final snapshot = await _db.collection('posts').get();
      return snapshot.docs.map((doc) {
        final d = doc.data();
        return PostModel(
          id: d['id']?.toString() ?? doc.id,
          imageUrl: d['imageUrl']?.toString() ?? '',
          username: d['username']?.toString() ?? '',
          userAvatar: d['userAvatar']?.toString() ?? '',
          caption: d['caption']?.toString() ?? '',
          likes: _parseInt(d['likes']),
          comments: _parseInt(d['comments']),
          isLiked: _parseBool(d['isLiked']),
          isSaved: _parseBool(d['isSaved']),
          createdAt: d['createdAt'] is Timestamp
              ? (d['createdAt'] as Timestamp).toDate()
              : DateTime.now(),
        );
      }).toList();
    } catch (e) {
      debugPrint('Error fetching posts: $e');
      return [];
    }
  }

  Future<List<StoryModel>> fetchStories() async {
    try {
      final snapshot = await _db.collection('stories').get();
      return snapshot.docs.map((doc) {
        final d = doc.data();
        return StoryModel(
          id: d['id']?.toString() ?? doc.id,
          username: d['username']?.toString() ?? '',
          avatarUrl: d['avatarUrl']?.toString() ?? '',
          isSeen: _parseBool(d['isSeen']),
          isOwn: _parseBool(d['isOwn']),
        );
      }).toList();
    } catch (e) {
      debugPrint('Error fetching stories: $e');
      return [];
    }
  }

  Future<void> toggleLikeReel(String id, bool liked) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  Future<void> toggleLikePost(String id, bool liked) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
