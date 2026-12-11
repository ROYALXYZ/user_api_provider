import 'package:flutter/foundation.dart';

import '../models/post.dart';
import '../services/api_service.dart';

/// Provider untuk mengelola state postingan (Latihan 1).
class PostProvider extends ChangeNotifier {
  final ApiService _apiService;

  PostProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  List<Post> _posts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => _posts.isEmpty && !_isLoading && !hasError;

  /// Memuat daftar postingan dari endpoint /posts.
  Future<void> fetchPosts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _posts = await _apiService.getPosts();
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _posts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Refresh data postingan.
  Future<void> refresh() async {
    await fetchPosts();
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
