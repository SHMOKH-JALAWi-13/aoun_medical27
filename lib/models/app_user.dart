class AppUser {
  static const String requester = 'requester'; // طالب مساعدة
  static const String volunteer = 'volunteer'; // متطوع

  final String id;
  final String name;
  final String phone;
  final String password;
  final String role;

  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.password,
    required this.role,
  });

  bool get isVolunteer => role == volunteer;
  String get roleLabel => isVolunteer ? 'متطوع' : 'طالب مساعدة';

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'password': password,
        'role': role,
      };

  factory AppUser.fromJson(Map<String, dynamic> j) => AppUser(
        id: j['id'] as String,
        name: j['name'] as String,
        phone: j['phone'] as String,
        password: j['password'] as String,
        role: j['role'] as String,
      );
}
