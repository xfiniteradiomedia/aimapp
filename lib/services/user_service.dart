
import 'dart:developer' as developer;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _usersCollection = 'users';

  Future<void> updateUser(AppUser user) async {
    try {
      await _firestore.collection(_usersCollection).doc(user.uid).update(user.toMap());
    } catch (e, s) {
      developer.log('Error updating user', name: 'UserService', error: e, stackTrace: s);
    }
  }
}
