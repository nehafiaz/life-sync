// ignore_for_file: deprecated_member_use

import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_model.dart';

class UserProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _firebaseUser;
  UserModel? _userProfile;
  bool _isLoading = false;
  String? _errorMessage;
  String? _errorCode; // 👈 NEW: To handle specific error codes

  // Getters
  User? get firebaseUser => _firebaseUser;
  UserModel? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get errorCode => _errorCode; // 👈 NEW Getter
  bool get isAuthenticated => _firebaseUser != null;

  /// 🔄 AUTO LOAD USER ON APP START
  UserProvider() {
    _firebaseUser = _auth.currentUser;
    if (_firebaseUser != null) {
      _loadUserProfile();
    }
  }

  // ================= SIGN UP =================
  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    _setLoading(true);

    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      _firebaseUser = credential.user;
      
      // Sync Auth Profile
      await _firebaseUser!.updateDisplayName(name);

      _userProfile = UserModel(
        id: _firebaseUser!.uid,
        name: name,
        email: email,
        createdAt: DateTime.now(),
        lastLoginAt: DateTime.now(),
      );

      await _firestore
          .collection('users')
          .doc(_firebaseUser!.uid)
          .set(_userProfile!.toMap());

      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      _errorCode = e.code; // 👈 Capture error code
    } catch (_) {
      _errorMessage = "Signup failed";
      _errorCode = "unknown";
    }

    _setLoading(false);
    return false;
  }

  // ================= SIGN IN =================
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    _setLoading(true);

    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _firebaseUser = credential.user;

      final docRef =
          _firestore.collection('users').doc(_firebaseUser!.uid);
      final doc = await docRef.get();

      /// 🔥 AUTO CREATE PROFILE IF FIRESTORE MISSING
      if (!doc.exists) {
        await docRef.set({
          'id': _firebaseUser!.uid,
          'name': _firebaseUser!.displayName ?? 'User',
          'email': _firebaseUser!.email,
          'createdAt': Timestamp.now(),
          'lastLoginAt': Timestamp.now(),
        });
      }

      await _loadUserProfile();
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      _errorCode = e.code; // 👈 Capture error code
    } catch (_) {
      _errorMessage = "Login failed";
      _errorCode = "unknown";
    }

    _setLoading(false);
    return false;
  }

  // ================= LOAD PROFILE =================
  Future<void> _loadUserProfile() async {
    if (_firebaseUser == null) return;

    final doc = await _firestore
        .collection('users')
        .doc(_firebaseUser!.uid)
        .get();

    if (doc.exists) {
      _userProfile = UserModel.fromMap(doc.data()!);
    }

    notifyListeners();
  }

  // ================= UPDATE PROFILE =================
  Future<bool> updateProfile({
    required String name,
    required String email,
  }) async {
    if (_firebaseUser == null) return false;

    _setLoading(true);

    try {
      if (email != _firebaseUser!.email) {
        await _firebaseUser!.updateEmail(email);
      }

      await _firestore.collection('users').doc(_firebaseUser!.uid).update({
        'name': name,
        'email': email,
        'lastLoginAt': Timestamp.now(),
      });

      _userProfile = UserModel(
        id: _firebaseUser!.uid,
        name: name,
        email: email,
        createdAt: _userProfile!.createdAt,
        lastLoginAt: DateTime.now(),
      );

      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = e.message;
      _errorCode = e.code; // 👈 Capture error code
    } catch (_) {
      _errorMessage = "Update failed";
      _errorCode = "unknown";
    }

    _setLoading(false);
    return false;
  }

  // ================= LOGOUT =================
  Future<void> signOut() async {
    await _auth.signOut();
    _firebaseUser = null;
    _userProfile = null;
    notifyListeners();
  }

  // ================= HELPERS =================
  void _setLoading(bool value) {
    _isLoading = value;
    _errorMessage = null;
    _errorCode = null; // 👈 Clear error code
    notifyListeners();
  }
}
