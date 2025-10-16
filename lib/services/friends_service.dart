
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FriendsService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get the current user's friends
  Stream<QuerySnapshot> getFriends() {
    final String currentUserId = _auth.currentUser!.uid;
    return _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('friends')
        .snapshots();
  }

  // Add a friend
  Future<void> addFriend(String friendEmail) async {
    final String currentUserId = _auth.currentUser!.uid;
    final QuerySnapshot userQuery = await _firestore
        .collection('users')
        .where('email', isEqualTo: friendEmail)
        .get();

    if (userQuery.docs.isNotEmpty) {
      final String friendId = userQuery.docs.first.id;
      await _firestore
          .collection('users')
          .doc(currentUserId)
          .collection('friends')
          .doc(friendId)
          .set({});
    }
  }

  // Remove a friend
  Future<void> removeFriend(String friendId) async {
    final String currentUserId = _auth.currentUser!.uid;
    await _firestore
        .collection('users')
        .doc(currentUserId)
        .collection('friends')
        .doc(friendId)
        .delete();
  }

  // Search for users
  Stream<QuerySnapshot> searchUsers(String query) {
    return _firestore
        .collection('users')
        .where('email', isGreaterThanOrEqualTo: query)
        .where('email', isLessThan: '$query\uf8ff')
        .snapshots();
  }
}
