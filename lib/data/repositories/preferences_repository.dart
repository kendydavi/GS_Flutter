import '../services/preferences_service.dart';

class PreferencesRepository {
  final PreferencesService _preferencesService;

  PreferencesRepository(this._preferencesService);

  Future<List<String>> getFavoriteLaunchIds() {
    return _preferencesService.getFavoriteLaunchIds();
  }

  Future<bool> isFavoriteLaunch(String launchId) {
    return _preferencesService.isFavoriteLaunch(launchId);
  }

  Future<void> toggleFavoriteLaunch(String launchId) {
    return _preferencesService.toggleFavoriteLaunch(launchId);
  }
}
