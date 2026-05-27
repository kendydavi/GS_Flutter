import '../../domain/models/mission_model.dart';
import '../services/mission_firestore_service.dart';

class MissionRepository {
  final MissionFirestoreService _missionService;

  MissionRepository(this._missionService);

  Stream<List<MissionModel>> getMissions(String userId) {
    return _missionService.getMissions(userId);
  }

  Future<void> addMission(String userId, MissionModel mission) async {
    return _missionService.addMission(userId, mission);
  }

  Future<void> deleteMission(String userId, String missionId) async {
    return _missionService.deleteMission(userId, missionId);
  }

  Future<void> updateMission(String userId, MissionModel mission) async {
    return _missionService.updateMission(userId, mission);
  }
}
