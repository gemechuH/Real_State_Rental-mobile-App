class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? profileImage;
  final List<String> preferences;
  final double? budgetMin;
  final double? budgetMax;
  final DateTime createdAt;
  final DateTime updatedAt;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.profileImage,
    this.preferences = const [],
    this.budgetMin,
    this.budgetMax,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'phone': phone,
    'profileImage': profileImage,
    'preferences': preferences,
    'budgetMin': budgetMin,
    'budgetMax': budgetMax,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] ?? '',
    name: json['name'] ?? '',
    email: json['email'] ?? '',
    phone: json['phone'],
    profileImage: json['profileImage'],
    preferences: List<String>.from(json['preferences'] ?? []),
    budgetMin: json['budgetMin']?.toDouble(),
    budgetMax: json['budgetMax']?.toDouble(),
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? profileImage,
    List<String>? preferences,
    double? budgetMin,
    double? budgetMax,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => User(
    id: id ?? this.id,
    name: name ?? this.name,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    profileImage: profileImage ?? this.profileImage,
    preferences: preferences ?? this.preferences,
    budgetMin: budgetMin ?? this.budgetMin,
    budgetMax: budgetMax ?? this.budgetMax,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}