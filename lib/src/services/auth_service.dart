import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Login com NIF + senha
  Future<User?> signInWithNifAndPassword(String nif, String senha) async {
    try {
      final email = '$nif@empresa.local';
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: senha,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      print('Erro ao logar: ${e.code}');
      rethrow;
    }
  }

  // Logout
  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;
}
