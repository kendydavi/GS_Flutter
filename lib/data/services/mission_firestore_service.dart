import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/models/mission_model.dart';

class MissionFirestoreService {
  final FirebaseFirestore _firestore;

  MissionFirestoreService(this._firestore);

  CollectionReference _missionsRef(String userId) {
    return _firestore.collection('users').doc(userId).collection('missions');
  }

  Stream<List<MissionModel>> getMissions(String userId) {
    return _missionsRef(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => MissionModel.fromFirestore(doc)).toList());
  }

  Future<void> addMission(String userId, MissionModel mission) async {
    final docRef = _missionsRef(userId).doc();
    mission.id = docRef.id;
    mission.userId = userId;
    await docRef.set({
      ...mission.toFirestore(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteMission(String userId, String missionId) async {
    await _missionsRef(userId).doc(missionId).delete();
  }

  Future<void> updateMission(String userId, MissionModel mission) async {
    await _missionsRef(userId).doc(mission.id).update(mission.toFirestore());
  }
}
