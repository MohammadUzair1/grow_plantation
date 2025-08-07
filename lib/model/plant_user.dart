class PlantUser {
  final String email;
  final String firstName;
  final String lastName;
  final String uid;
  final String role;

  PlantUser(
      {required this.email,
      required this.firstName,
      required this.lastName,
      required this.uid,
      required this.role});

  /// 🧱 From Firestore document
  factory PlantUser.fromMap(Map<String, dynamic> map) {
    return PlantUser(
      uid: map['uid'],
      email: map['email'] ?? '',
      firstName: map['firstName'] ?? '',
      lastName: map['lastName'] ?? '',
      role: map['role'],
    );
  }

  /// 📤 To Firestore document
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'uid': uid,
      'role': role,
    };
  }
}
