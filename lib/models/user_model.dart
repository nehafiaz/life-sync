// import 'package:cloud_firestore/cloud_firestore.dart';

// class UserModel {
//   final String id;
//   final String name;
//   final String email;
//   final String? profileImageUrl;
//   final DateTime createdAt;
//   final DateTime? lastLoginAt;

//   UserModel({
//     required this.id,
//     required this.name,
//     required this.email,
//     this.profileImageUrl,
//     required this.createdAt,
//     this.lastLoginAt,
//   });

//   // Create UserModel from Firestore document
//   factory UserModel.fromFirestore(DocumentSnapshot doc) {
//     final data = doc.data() as Map<String, dynamic>;
//     return UserModel(
//       id: doc.id,
//       name: data['name'] ?? '',
//       email: data['email'] ?? '',
//       profileImageUrl: data['profileImageUrl'],
//       createdAt: (data['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
//       lastLoginAt: (data['lastLoginAt'] as Timestamp?)?.toDate(),
//     );
//   }

//   // Create UserModel from JSON
//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       id: json['id'] ?? '',
//       name: json['name'] ?? '',
//       email: json['email'] ?? '',
//       profileImageUrl: json['profileImageUrl'],
//       createdAt: json['createdAt'] is Timestamp
//           ? (json['createdAt'] as Timestamp).toDate()
//           : DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
//       lastLoginAt: json['lastLoginAt'] != null
//           ? (json['lastLoginAt'] is Timestamp
//               ? (json['lastLoginAt'] as Timestamp).toDate()
//               : DateTime.parse(json['lastLoginAt']))
//           : null,
//     );
//   }

//   // Convert UserModel to JSON for Firestore
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'email': email,
//       'profileImageUrl': profileImageUrl,
//       'createdAt': Timestamp.fromDate(createdAt),
//       'lastLoginAt': lastLoginAt != null ? Timestamp.fromDate(lastLoginAt!) : null,
//     };
//   }

//   // Create a copy with updated fields
//   UserModel copyWith({
//     String? id,
//     String? name,
//     String? email,
//     String? profileImageUrl,
//     DateTime? createdAt,
//     DateTime? lastLoginAt,
//   }) {
//     return UserModel(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       profileImageUrl: profileImageUrl ?? this.profileImageUrl,
//       createdAt: createdAt ?? this.createdAt,
//       lastLoginAt: lastLoginAt ?? this.lastLoginAt,
//     );
//   }
// }




import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final DateTime createdAt;
  final DateTime lastLoginAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.createdAt,
    required this.lastLoginAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'createdAt': Timestamp.fromDate(createdAt),
      'lastLoginAt': Timestamp.fromDate(lastLoginAt),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      lastLoginAt: (map['lastLoginAt'] as Timestamp).toDate(),
    );
  }
}
