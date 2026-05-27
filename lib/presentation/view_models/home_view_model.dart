import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../../data/repositories/auth_repository.dart';
import '../../data/repositories/mission_repository.dart';
import '../../domain/models/mission_model.dart';

class HomeViewModel extends ChangeNotifier {
  final MissionRepository _missionRepository;
  final AuthRepository _authRepository;

  HomeViewModel(this._missionRepository, this._authRepository);

  String get _userId => _authRepository.currentUser?.uid ?? '';

  Stream<List<MissionModel>> get missionsStream {
    return _missionRepository.getMissions(_userId);
  }

  Future<void> addMission(MissionModel mission) async {
    await _missionRepository.addMission(_userId, mission);
  }

  Future<void> deleteMission(String missionId) async {
    await _missionRepository.deleteMission(_userId, missionId);
  }

  Future<void> updateMission(MissionModel mission) async {
    await _missionRepository.updateMission(_userId, mission);
  }

  Future<void> signOut() async {
    await _authRepository.signOut();
  }

  User? get currentUser => _authRepository.currentUser;
}
