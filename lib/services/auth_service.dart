// lib/services/auth_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // GET CURRENT USER
  User? get currentUser => _auth.currentUser;

  // LOGIN EMAIL / PASSWORD
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Terjadi kesalahan: $e";
    }
  }

  // REGISTER EMAIL / PASSWORD + SIMPAN KE FIRESTORE
  Future<String?> register(String email, String password, String username) async {
    try {
      // 1) buat akun di Firebase Auth
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = userCred.user!.uid;

      // 2) simpan data user ke Firestore (collection: users)
      await _db.collection('users').doc(uid).set({
        'username': username,
        'email': email,
        'created_at': DateTime.now(),
      });

      return null;
    } on FirebaseAuthException catch (e) {
      return e.message;
    } catch (e) {
      return "Terjadi error: $e";
    }
  }

  // LOGOUT
  Future<void> logout() async {
    await _auth.signOut();
    if (!kIsWeb) {
      await GoogleSignIn().signOut();
    }
  }
}
