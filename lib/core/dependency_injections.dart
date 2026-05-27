import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/services/auth_firebase_service.dart';
import '../data/services/mission_firestore_service.dart';
import '../data/services/launch_api_service.dart';
import '../data/services/preferences_service.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/mission_repository.dart';
import '../data/repositories/launch_repository.dart';
import '../data/repositories/preferences_repository.dart';
import '../presentation/view_models/login_view_model.dart';
import '../presentation/view_models/registration_view_model.dart';
import '../presentation/view_models/home_view_model.dart';
import '../presentation/view_models/launches_view_model.dart';

final getIt = GetIt.instance;

void setupDependencyInjections() {
  // Firebase Instances
  getIt.registerLazySingleton(() => FirebaseAuth.instance);
  getIt.registerLazySingleton(() => FirebaseFirestore.instance);

  // Services
  getIt.registerLazySingleton(
      () => AuthFirebaseService(getIt<FirebaseAuth>()));
  getIt.registerLazySingleton(
      () => MissionFirestoreService(getIt<FirebaseFirestore>()));
  getIt.registerLazySingleton(() => LaunchApiService());
  getIt.registerLazySingleton(() => PreferencesService());

  // Repositories
  getIt.registerLazySingleton(
      () => AuthRepository(getIt<AuthFirebaseService>()));
  getIt.registerLazySingleton(
      () => MissionRepository(getIt<MissionFirestoreService>()));
  getIt.registerLazySingleton(
      () => LaunchRepository(getIt<LaunchApiService>()));
  getIt.registerLazySingleton(
      () => PreferencesRepository(getIt<PreferencesService>()));

  // ViewModels
  getIt.registerFactory(
      () => LoginViewModel(getIt<AuthRepository>()));
  getIt.registerFactory(
      () => RegistrationViewModel(getIt<AuthRepository>()));
  getIt.registerFactory(
      () => HomeViewModel(getIt<MissionRepository>(), getIt<AuthRepository>()));
  getIt.registerFactory(
      () => LaunchesViewModel(getIt<LaunchRepository>(), getIt<PreferencesRepository>()));
}
