enum InquiryType { viewing, information, contact }
enum InquiryStatus { pending, responded, closed }

class Inquiry {
  final String id;
  final String userId;
  final String propertyId;
  final InquiryType type;
  final String message;
  final String userContact;
  final InquiryStatus status;
  final String? response;
  final DateTime createdAt;
  final DateTime updatedAt;

  Inquiry({
    required this.id,
    required this.userId,
    required this.propertyId,
    required this.type,
    required this.message,
    required this.userContact,
    this.status = InquiryStatus.pending,
    this.response,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'userId': userId,
    'propertyId': propertyId,
    'type': type.name,
    'message': message,
    'userContact': userContact,
    'status': status.name,
    'response': response,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Inquiry.fromJson(Map<String, dynamic> json) => Inquiry(
    id: json['id'] ?? '',
    userId: json['userId'] ?? '',
    propertyId: json['propertyId'] ?? '',
    type: InquiryType.values.firstWhere(
      (t) => t.name == json['type'],
      orElse: () => InquiryType.information,
    ),
    message: json['message'] ?? '',
    userContact: json['userContact'] ?? '',
    status: InquiryStatus.values.firstWhere(
      (s) => s.name == json['status'],
      orElse: () => InquiryStatus.pending,
    ),
    response: json['response'],
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );

  Inquiry copyWith({
    String? id,
    String? userId,
    String? propertyId,
    InquiryType? type,
    String? message,
    String? userContact,
    InquiryStatus? status,
    String? response,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Inquiry(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    propertyId: propertyId ?? this.propertyId,
    type: type ?? this.type,
    message: message ?? this.message,
    userContact: userContact ?? this.userContact,
    status: status ?? this.status,
    response: response ?? this.response,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}