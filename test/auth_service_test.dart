
import 'package:aim2025/services/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'auth_service_test.mocks.dart';

@GenerateMocks([
  FirebaseAuth,
  GoogleSignIn,
  UserCredential,
  GoogleSignInAccount,
  GoogleSignInAuthentication,
  User
])
void main() {
  group('AuthService', () {
    late AuthService authService;
    late MockFirebaseAuth mockFirebaseAuth;
    late MockGoogleSignIn mockGoogleSignIn;

    setUp(() {
      mockFirebaseAuth = MockFirebaseAuth();
      mockGoogleSignIn = MockGoogleSignIn();
      authService = AuthService(
        auth: mockFirebaseAuth,
        googleSignIn: mockGoogleSignIn,
      );
    });

    test('authStateChanges returns a stream of users', () {
      // Arrange
      when(mockFirebaseAuth.authStateChanges())
          .thenAnswer((_) => Stream.value(MockUser()));

      // Act
      final result = authService.authStateChanges();

      // Assert
      expect(result, isA<Stream<User?>>());
    });

    test('signInWithEmailAndPassword success', () async {
      // Arrange
      final userCredential = MockUserCredential();
      final user = MockUser();
      when(userCredential.user).thenReturn(user);
      when(mockFirebaseAuth.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).thenAnswer((_) async => userCredential);

      // Act
      final result = await authService.signInWithEmailAndPassword(
          'test@example.com', 'password');

      // Assert
      expect(result, isNotNull);
      expect(result, isA<User>());
      verify(mockFirebaseAuth.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).called(1);
    });

    test('signInWithEmailAndPassword failure', () async {
      // Arrange
      when(mockFirebaseAuth.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).thenThrow(FirebaseAuthException(code: 'user-not-found'));

      // Act & Assert
      expect(
          () => authService.signInWithEmailAndPassword(
              'test@example.com', 'password'),
          throwsA(isA<FirebaseAuthException>()));
      verify(mockFirebaseAuth.signInWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).called(1);
    });

    test('registerWithEmailAndPassword success', () async {
      // Arrange
      final userCredential = MockUserCredential();
      final user = MockUser();
      when(userCredential.user).thenReturn(user);
      when(mockFirebaseAuth.createUserWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).thenAnswer((_) async => userCredential);
      when(user.updateDisplayName(any)).thenAnswer((_) async {});

      // Act
      final result = await authService.registerWithEmailAndPassword(
          'test@example.com', 'password', 'testuser');

      // Assert
      expect(result, isNotNull);
      expect(result, isA<User>());
      verify(mockFirebaseAuth.createUserWithEmailAndPassword(
        email: 'test@example.com',
        password: 'password',
      )).called(1);
      verify(user.updateDisplayName('testuser')).called(1);
    });

    test('signInWithGoogle success', () async {
      // Arrange
      final googleSignInAccount = MockGoogleSignInAccount();
      final googleSignInAuthentication = MockGoogleSignInAuthentication();
      final userCredential = MockUserCredential();
      final user = MockUser();

      when(mockGoogleSignIn.signIn()).thenAnswer((_) async => googleSignInAccount);
      when(googleSignInAccount.authentication)
          .thenAnswer((_) async => googleSignInAuthentication);
      when(googleSignInAuthentication.idToken).thenReturn('test_id_token');
      when(mockFirebaseAuth.signInWithCredential(any))
          .thenAnswer((_) async => userCredential);
      when(userCredential.user).thenReturn(user);

      // Act
      final result = await authService.signInWithGoogle();

      // Assert
      expect(result, isNotNull);
      expect(result, isA<User>());
      verify(mockGoogleSignIn.signIn()).called(1);
      verify(mockFirebaseAuth.signInWithCredential(any)).called(1);
    });

    test('signOut success', () async {
      // Arrange
      when(mockFirebaseAuth.signOut()).thenAnswer((_) async {});
      when(mockGoogleSignIn.signOut()).thenAnswer((_) async {});

      // Act
      await authService.signOut();

      // Assert
      verify(mockFirebaseAuth.signOut()).called(1);
      verify(mockGoogleSignIn.signOut()).called(1);
    });
  });
}
