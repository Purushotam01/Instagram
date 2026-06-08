import 'package:flutter/material.dart';
import 'package:reel/data/models/post_model.dart';
import 'package:reel/data/models/story_model.dart';
import 'package:reel/data/services/firestore_service.dart';

enum HomeStatus { idle, loading, loaded, error }

class HomeViewModel extends ChangeNotifier {
  final _service = FirestoreService();

  HomeStatus _status = HomeStatus.idle;
  List<PostModel> _posts = [];
  List<StoryModel> _stories = [];
  String _error = '';

  HomeStatus get status => _status;
  List<PostModel> get posts => List.unmodifiable(_posts);
  List<StoryModel> get stories => List.unmodifiable(_stories);
  String get error => _error;
  bool get isLoading => _status == HomeStatus.loading;

  Future<void> fetchFeed() async {
    _status = HomeStatus.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _service.fetchPosts(),
        _service.fetchStories(),
      ]);
      _posts = results[0] as List<PostModel>;
      _stories = results[1] as List<StoryModel>;
      _status = HomeStatus.loaded;
    } catch (e) {
      _error = e.toString();
      _status = HomeStatus.error;
    }
    notifyListeners();
  }

  Future<void> toggleLike(int index) async {
    final p = _posts[index];
    _posts[index] = p.copyWith(
      isLiked: !p.isLiked,
      likes: p.isLiked ? p.likes - 1 : p.likes + 1,
    );
    notifyListeners();
    await _service.toggleLikePost(p.id, !p.isLiked);
  }

  void toggleSave(int index) {
    final p = _posts[index];
    _posts[index] = p.copyWith(isSaved: !p.isSaved);
    notifyListeners();
  }
}
