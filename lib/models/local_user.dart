class LocalUser {
  final String uid;
  final String? displayName;
  final String email;

  const LocalUser({
    required this.uid,
    required this.displayName,
    required this.email,
  });

  factory LocalUser.fromJson(Map<String, dynamic> j) => LocalUser(
        uid: j['uid'] as String,
        displayName: j['displayName'] as String?,
        email: j['email'] as String,
      );

  Map<String, dynamic> toJson() => {
        'uid': uid,
        'displayName': displayName,
        'email': email,
      };
}
