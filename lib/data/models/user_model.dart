import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String gender;
  final String dob;
  final DateTime createdAt;
  final bool isPro;
  final String? profileImageUrl;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.gender,
    required this.dob,
    required this.createdAt,
    this.isPro = false,
    this.profileImageUrl,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      gender: map['gender'] ?? '',
      dob: map['dob'] ?? '',
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      isPro: map['isPro'] ?? false,
      profileImageUrl: map['profileImageUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "fullName": fullName,
      "email": email,
      "gender": gender,
      "dob": dob,
      "createdAt": Timestamp.fromDate(createdAt),
      "isPro": isPro,
      "profileImageUrl": profileImageUrl,
    };
  }
}