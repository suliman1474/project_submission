import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/user_model.dart';
import 'package:path/path.dart' as p;
class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  Future<void> saveUser(UserModel user) async {
    await _firestore.collection("users").doc(user.uid).set(user.toMap());
  }

  Future<UserModel?> getUser(String uid) async {
    final doc = await _firestore.collection("users").doc(uid).get();
    if (doc.exists && doc.data() != null) {
      return UserModel.fromMap(doc.data()!);
    }
    return null;
  }

  Future<String> uploadProfileImage(String uid, File imageFile) async {
    final ref = _storage.ref().child('user_images').child('$uid.jpg');
    await ref.putFile(imageFile);
    return await ref.getDownloadURL();
  }
  Future<String> saveImageLocally(String uid, File imageFile) async {
    final directory = await getApplicationDocumentsDirectory();
    final String extension = p.extension(imageFile.path);
    final String fileName = "profile_$uid$extension";
    final File localImage = await imageFile.copy('${directory.path}/$fileName');

    return localImage.path; // This returns the local internal path
  }
  Future<void> updateUserDetails(UserModel user) async {
    await _firestore.collection("users").doc(user.uid).update(user.toMap());
  }
}