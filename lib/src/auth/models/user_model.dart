class User {
  final String uid;
  final String name;
  final String email;
  final String profileImageUrl;
  final String role;
  final bool isBlocked;

  User({
    required this.uid,
    required this.name,
    required this.email,
    this.profileImageUrl = '',
    this.role = 'user',
    this.isBlocked = false,
  });

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'name': name,
    'email': email,
    'profileImageUrl': profileImageUrl,
    'role': role,
    'isBlocked': isBlocked,
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    uid: json['uid'],
    name: json['name'],
    email: json['email'],
    profileImageUrl: json['profileImageUrl'],
    role: json['role'],
    isBlocked: json['isBlocked'],
  );
}
