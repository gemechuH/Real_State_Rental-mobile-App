class Favorite {
  final String id;
  final String userId;
  final String propertyId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Favorite({
    required this.id,
    required this.userId,
    required this.propertyId,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'propertyId': propertyId,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
    id: json['id'] ?? '',
    userId: json['userId'] ?? '',
    propertyId: json['propertyId'] ?? '',
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );

  Favorite copyWith({
    String? id,
    String? userId,
    String? propertyId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Favorite(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    propertyId: propertyId ?? this.propertyId,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}