import 'package:flutter/material.dart';
import '../../data/repositories/launch_repository.dart';
import '../../data/repositories/preferences_repository.dart';
import '../../domain/models/launch_model.dart';

enum LaunchState { initial, loading, success, error }

class LaunchesViewModel extends ChangeNotifier {
  final LaunchRepository _launchRepository;
  final PreferencesRepository _preferencesRepository;

  LaunchesViewModel(this._launchRepository, this._preferencesRepository);

  LaunchState _state = LaunchState.initial;
  LaunchState get state => _state;

  List<LaunchModel> _launches = [];
  List<LaunchModel> get launches => _launches;

  Set<String> _favoriteIds = {};
  Set<String> get favoriteIds => _favoriteIds;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  bool _showingUpcoming = true;
  bool get showingUpcoming => _showingUpcoming;

  Future<void> loadUpcomingLaunches() async {
    _showingUpcoming = true;
    await _fetchLaunches(() => _launchRepository.getUpcomingLaunches());
  }

  Future<void> loadPastLaunches() async {
    _showingUpcoming = false;
    await _fetchLaunches(() => _launchRepository.getPastLaunches(limit: 10));
  }

  Future<void> _fetchLaunches(
      Future<List<LaunchModel>> Function() fetcher) async {
    _state = LaunchState.loading;
    notifyListeners();

    try {
      _launches = await fetcher();
      await _loadFavorites();
      _state = LaunchState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      _state = LaunchState.error;
      debugPrint('Erro ao carregar lançamentos: $e');
    }
    notifyListeners();
  }

  Future<void> _loadFavorites() async {
    final ids = await _preferencesRepository.getFavoriteLaunchIds();
    _favoriteIds = ids.toSet();
  }

  Future<void> toggleFavorite(String launchId) async {
    await _preferencesRepository.toggleFavoriteLaunch(launchId);
    if (_favoriteIds.contains(launchId)) {
      _favoriteIds.remove(launchId);
    } else {
      _favoriteIds.add(launchId);
    }
    notifyListeners();
  }

  bool isFavorite(String launchId) => _favoriteIds.contains(launchId);
}
