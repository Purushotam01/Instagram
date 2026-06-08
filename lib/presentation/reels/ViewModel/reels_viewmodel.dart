import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:cached_video_player_plus/cached_video_player_plus.dart';
import 'package:reel/data/models/reel_model.dart';
import 'package:reel/data/services/firestore_service.dart';

enum ReelsStatus { idle, loading, loaded, error }

class ReelsViewModel extends ChangeNotifier {
  final _service = FirestoreService();

  ReelsStatus _status = ReelsStatus.idle;
  List<ReelModel> _reels = [];
  String _error = '';
  int _currentIndex = 0;
  bool _isTabActive = false;

  final Map<int, CachedVideoPlayerPlus> _players = {};
  final Set<int> _initializing = {};
  final Set<int> _initialized = {};
  final Map<int, String> _initErrors = {};

  static const _preloadCount = 2;

  ReelsStatus get status => _status;
  List<ReelModel> get reels => List.unmodifiable(_reels);
  String get error => _error;
  bool get isLoading => _status == ReelsStatus.loading;
  int get currentIndex => _currentIndex;

  VideoPlayerController? controllerAt(int i) {
    if (_players[i] != null && _players[i]!.isInitialized) {
      return _players[i]!.controller;
    }
    return null;
  }

  bool isMuted(int i) => (controllerAt(i)?.value.volume ?? 1.0) == 0.0;
  String? initErrorAt(int i) => _initErrors[i];

  void playCurrentVideo() {
    controllerAt(_currentIndex)?.play();
  }

  void pauseCurrentVideo() {
    controllerAt(_currentIndex)?.pause();
  }

  void setTabActive(bool active) {
    _isTabActive = active;
    if (_isTabActive) {
      playCurrentVideo();
    } else {
      pauseCurrentVideo();
    }
  }

  Future<void> fetchReels() async {
    if (_status == ReelsStatus.loading) return;
    _status = ReelsStatus.loading;
    notifyListeners();
    try {
      _reels = await _service.fetchReels();
      _status = ReelsStatus.loaded;
      notifyListeners();
      _preloadFrom(0);
    } catch (e) {
      _error = e.toString();
      _status = ReelsStatus.error;
      notifyListeners();
    }
  }

  Future<void> onPageChanged(int index) async {
    controllerAt(_currentIndex)?.pause();
    _currentIndex = index;
    notifyListeners();

    final c = controllerAt(index);
    if (c != null && c.value.isInitialized) {
      await c.seekTo(Duration.zero);
      await c.play();
    }
    _preloadFrom(index);
    _evictOld(index);
  }

  Future<void> toggleLike(int index) async {
    final r = _reels[index];
    _reels[index] = r.copyWith(
      isLiked: !r.isLiked,
      likes: r.isLiked ? r.likes - 1 : r.likes + 1,
    );
    notifyListeners();
    await _service.toggleLikeReel(r.id, !r.isLiked);
  }

  void toggleFollow(int index) {
    _reels[index] = _reels[index].copyWith(
      isFollowing: !_reels[index].isFollowing,
    );
    notifyListeners();
  }

  void toggleMute(int index) {
    final c = controllerAt(index);
    if (c == null) return;
    c.setVolume(c.value.volume == 0 ? 1.0 : 0.0);
    notifyListeners();
  }

  Future<void> retryInit(int index) async {
    _initErrors.remove(index);
    _initializing.remove(index);
    _initialized.remove(index);
    notifyListeners();
    await _initController(index);
  }

  Future<void> _preloadFrom(int from) async {
    if (_reels.isEmpty) return;
    final end = (from + _preloadCount).clamp(0, _reels.length - 1);
    final futures = <Future<void>>[];
    for (int i = from; i <= end; i++) {
      if (!_initialized.contains(i) && !_initializing.contains(i)) {
        futures.add(_initController(i));
      }
    }
    await Future.wait(futures, eagerError: false);
  }

  Future<void> _initController(int index) async {
    if (_players.containsKey(index)) return;
    if (index < 0 || index >= _reels.length) return;
    if (_initializing.contains(index)) return;

    _initializing.add(index);
    _initErrors.remove(index);

    final player = CachedVideoPlayerPlus.networkUrl(
      Uri.parse(_reels[index].videoUrl),
    );

    try {
      await player.initialize().timeout(
            const Duration(seconds: 20),
            onTimeout: () => throw Exception('Video load timed out after 20s'),
          );
      player.controller.setLooping(true);
      _players[index] = player;
      _initialized.add(index);
      _initializing.remove(index);
      if (index == _currentIndex && _isTabActive) await player.controller.play();
      notifyListeners();
    } catch (e) {
      _initializing.remove(index);
      _initErrors[index] = e.toString();
      debugPrint('ReelsVM: init failed [$index] → $e');
      if (player.isInitialized) {
        await player.dispose();
      }
      notifyListeners();
    }
  }

  void _evictOld(int current) {
    final stale = _players.keys.where((i) => i < current - 1).toList();
    for (final i in stale) {
      _players[i]?.dispose();
      _players.remove(i);
      _initialized.remove(i);
    }
  }

  @override
  void dispose() {
    for (final p in _players.values) {
      p.dispose();
    }
    super.dispose();
  }
}
