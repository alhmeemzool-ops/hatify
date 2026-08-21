import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  String? verificationId;

  Stream<User?> get authState => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<void> sendOtp(String phone, {required void Function() codeSent}) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (credential) async { await _auth.signInWithCredential(credential); },
      verificationFailed: (e) => throw FirebaseAuthException(code: e.code, message: e.message),
      codeSent: (id, _) { verificationId = id; codeSent(); },
      codeAutoRetrievalTimeout: (id) => verificationId = id,
    );
  }

  Future<UserCredential> verifyOtp(String code) async {
    final id = verificationId;
    if (id == null) throw Exception('أرسل رمز التحقق أولاً');
    return _auth.signInWithCredential(PhoneAuthProvider.credential(verificationId: id, smsCode: code));
  }

  Future<void> ensureProfile() async {
    final u = currentUser;
    if (u == null) return;
    final ref = _db.collection('users').doc(u.uid);
    final snap = await ref.get();
    if (!snap.exists) await ref.set({'phone': u.phoneNumber ?? '', 'name': 'مستخدم Hatify', 'state': '', 'city': '', 'verified': false, 'rating': 0.0, 'ratingCount': 0, 'activeAds': 0, 'createdAt': FieldValue.serverTimestamp()});
  }
  Future<void> signOut() => _auth.signOut();
}
