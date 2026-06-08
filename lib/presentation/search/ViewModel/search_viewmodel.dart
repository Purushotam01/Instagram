import 'package:flutter/material.dart';

class SearchViewModel extends ChangeNotifier {
  String _query = '';
  String get query => _query;
  bool get hasQuery => _query.isNotEmpty;

  final List<Map<String, dynamic>> _all = List.generate(
    21,
    (i) => {
      'id': 'item_$i',
      'imageUrl': 'https://picsum.photos/seed/search$i/300/300',
      'username': 'user_${i}_handle',
      'isVideo': i % 5 == 0,
    },
  );

  List<Map<String, dynamic>> get results {
    if (_query.isEmpty) return _all;
    return _all
        .where(
          (item) => (item['username'] as String).toLowerCase().contains(
                _query.toLowerCase(),
              ),
        )
        .toList();
  }

  void onSearch(String q) {
    _query = q;
    notifyListeners();
  }

  void clear() {
    _query = '';
    notifyListeners();
  }
}
