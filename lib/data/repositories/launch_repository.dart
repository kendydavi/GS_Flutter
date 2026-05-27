import '../../domain/models/launch_model.dart';
import '../services/launch_api_service.dart';

class LaunchRepository {
  final LaunchApiService _apiService;

  LaunchRepository(this._apiService);

  Future<List<LaunchModel>> getUpcomingLaunches() {
    return _apiService.getUpcomingLaunches();
  }

  Future<List<LaunchModel>> getPastLaunches({int limit = 10}) {
    return _apiService.getPastLaunches(limit: limit);
  }

  Future<LaunchModel> getLatestLaunch() {
    return _apiService.getLatestLaunch();
  }
}
