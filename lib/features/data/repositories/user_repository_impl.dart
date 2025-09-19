import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider_and_database/features/domain/repositories/user_repository.dart';
import '../../domain/entities/user_entity.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<UserEntity?> login(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _userFromFirebase(result.user);
  }

  @override
  Future<UserEntity?> register(
    String email,
    String password,
    String username,
  ) async {
    final result = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await _firestore.collection('users').doc(result.user!.uid).set({
      'username': username,
      'email': email,
    });
    return UserEntity(id: result.user!.uid, username: username, email: email);
  }

  @override
  Future<void> logout() async {
    await _auth.signOut();
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    final doc = await _firestore.collection('users').doc(user.uid).get();
    if (!doc.exists) return null;

    return UserEntity(
      id: user.uid,
      username: doc['username'],
      email: user.email ?? "",
    );
  }

  @override
  Future<void> changeUsername(String newUsername) async {
    final user = _auth.currentUser;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).update({
        'username': newUsername,
      });
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user != null) {
      await _firestore.collection('users').doc(user.uid).delete();
      await user.delete();
    }
  }

  UserEntity _userFromFirebase(User? user) {
    if (user == null) return throw Exception("No user found");
    return UserEntity(id: user.uid, username: "", email: user.email ?? "");
  }
}
