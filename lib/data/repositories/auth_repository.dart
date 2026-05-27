import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_firebase_service.dart';

class AuthRepository {
  final AuthFirebaseService _authService;

  AuthRepository(this._authService);

  Future<void> signIn(String email, String password) async {
    return _authService.signIn(email, password);
  }

  Future<void> signUp(String email, String password) async {
    return _authService.signUp(email, password);
  }

  Future<void> signOut() async {
    return _authService.signOut();
  }

  Stream<User?> get authStateChanges => _authService.authStateChanges;

  User? get currentUser => _authService.currentUser;
}
