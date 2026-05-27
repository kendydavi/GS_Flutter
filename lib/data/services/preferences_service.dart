import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _favoritesKey = 'favorite_launches';

  Future<List<String>> getFavoriteLaunchIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }

  Future<bool> isFavoriteLaunch(String launchId) async {
    final favorites = await getFavoriteLaunchIds();
    return favorites.contains(launchId);
  }

  Future<void> addFavoriteLaunch(String launchId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];
    if (!favorites.contains(launchId)) {
      favorites.add(launchId);
      await prefs.setStringList(_favoritesKey, favorites);
    }
  }

  Future<void> removeFavoriteLaunch(String launchId) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoritesKey) ?? [];
    favorites.remove(launchId);
    await prefs.setStringList(_favoritesKey, favorites);
  }

  Future<void> toggleFavoriteLaunch(String launchId) async {
    if (await isFavoriteLaunch(launchId)) {
      await removeFavoriteLaunch(launchId);
    } else {
      await addFavoriteLaunch(launchId);
    }
  }
}
