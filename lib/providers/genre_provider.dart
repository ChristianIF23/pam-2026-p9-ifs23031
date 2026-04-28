import 'package:flutter/foundation.dart';
import '../../data/services/genre_service.dart';
import '../../data/models/genre_model.dart';

class GenreProvider extends ChangeNotifier {
  List<GenreModel> _genres = [];
  bool _isLoading = false;
  bool _isGenerating = false;
  String? _error;
  int _currentPage = 1;
  bool _hasMore = true;

  List<GenreModel> get genres => _genres;
  bool get isLoading => _isLoading;
  bool get isGenerating => _isGenerating;
  String? get error => _error;

  Future<void> fetchGenres({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _genres = [];
    }

    if (!_hasMore || _isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await GenreService.getGenres(_currentPage);

      if (data.containsKey('data')) {
        final List<dynamic> genreList = data['data'];
        _genres.addAll(
          genreList.map((json) => GenreModel.fromJson(json)).toList(),
        );
      }

      if (data.containsKey('meta')) {
        final meta = data['meta'];
        final total = meta['total'] ?? 0;
        _hasMore = _genres.length < total;
      }

      _currentPage++;
    } catch (e) {
      _error = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> generate(String theme, int total) async {
    _isGenerating = true;
    _error = null;
    notifyListeners();

    try {
      await GenreService.generateGenre(theme, total);
      await fetchGenres(refresh: true);
    } catch (e) {
      _error = e.toString();
    }

    _isGenerating = false;
    notifyListeners();
  }
}
