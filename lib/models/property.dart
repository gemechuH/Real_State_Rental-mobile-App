enum PropertyType { house, apartment, villa, condo, studio, commercial }
enum PropertyStatus { forRent, forSale, both }
enum RentalPeriod { daily, weekly, monthly, yearly }

class Property {
  final String id;
  final String title;
  final String description;
  final PropertyType type;
  final PropertyStatus status;
  final double price;
  final double? salePrice;
  final List<RentalPeriod> availableRentalPeriods;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final double latitude;
  final double longitude;
  final int bedrooms;
  final int bathrooms;
  final double area;
  final List<String> images;
  final List<String> amenities;
  final String ownerId;
  final String ownerName;
  final String ownerContact;
  final bool isAvailable;
  final DateTime createdAt;
  final DateTime updatedAt;

  Property({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.status,
    required this.price,
    this.salePrice,
    this.availableRentalPeriods = const [RentalPeriod.monthly],
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.latitude,
    required this.longitude,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
    required this.images,
    this.amenities = const [],
    required this.ownerId,
    required this.ownerName,
    required this.ownerContact,
    this.isAvailable = true,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullAddress => '$address, $city, $state $zipCode';

  String get formattedPrice {
    if (status == PropertyStatus.forSale) {
      return '\$${price.toStringAsFixed(0)}';
    }
    return '\$${price.toStringAsFixed(0)}/month';
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'type': type.name,
    'status': status.name,
    'price': price,
    'salePrice': salePrice,
    'availableRentalPeriods': availableRentalPeriods.map((p) => p.name).toList(),
    'address': address,
    'city': city,
    'state': state,
    'zipCode': zipCode,
    'latitude': latitude,
    'longitude': longitude,
    'bedrooms': bedrooms,
    'bathrooms': bathrooms,
    'area': area,
    'images': images,
    'amenities': amenities,
    'ownerId': ownerId,
    'ownerName': ownerName,
    'ownerContact': ownerContact,
    'isAvailable': isAvailable,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Property.fromJson(Map<String, dynamic> json) => Property(
    id: json['id'] ?? '',
    title: json['title'] ?? '',
    description: json['description'] ?? '',
    type: PropertyType.values.firstWhere(
      (t) => t.name == json['type'],
      orElse: () => PropertyType.house,
    ),
    status: PropertyStatus.values.firstWhere(
      (s) => s.name == json['status'],
      orElse: () => PropertyStatus.forRent,
    ),
    price: (json['price'] ?? 0).toDouble(),
    salePrice: json['salePrice']?.toDouble(),
    availableRentalPeriods: (json['availableRentalPeriods'] as List?)
        ?.map((p) => RentalPeriod.values.firstWhere((r) => r.name == p))
        .toList() ?? [RentalPeriod.monthly],
    address: json['address'] ?? '',
    city: json['city'] ?? '',
    state: json['state'] ?? '',
    zipCode: json['zipCode'] ?? '',
    latitude: (json['latitude'] ?? 0).toDouble(),
    longitude: (json['longitude'] ?? 0).toDouble(),
    bedrooms: json['bedrooms'] ?? 0,
    bathrooms: json['bathrooms'] ?? 0,
    area: (json['area'] ?? 0).toDouble(),
    images: List<String>.from(json['images'] ?? []),
    amenities: List<String>.from(json['amenities'] ?? []),
    ownerId: json['ownerId'] ?? '',
    ownerName: json['ownerName'] ?? '',
    ownerContact: json['ownerContact'] ?? '',
    isAvailable: json['isAvailable'] ?? true,
    createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    updatedAt: DateTime.tryParse(json['updatedAt'] ?? '') ?? DateTime.now(),
  );

  Property copyWith({
    String? id,
    String? title,
    String? description,
    PropertyType? type,
    PropertyStatus? status,
    double? price,
    double? salePrice,
    List<RentalPeriod>? availableRentalPeriods,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    double? latitude,
    double? longitude,
    int? bedrooms,
    int? bathrooms,
    double? area,
    List<String>? images,
    List<String>? amenities,
    String? ownerId,
    String? ownerName,
    String? ownerContact,
    bool? isAvailable,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Property(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    type: type ?? this.type,
    status: status ?? this.status,
    price: price ?? this.price,
    salePrice: salePrice ?? this.salePrice,
    availableRentalPeriods: availableRentalPeriods ?? this.availableRentalPeriods,
    address: address ?? this.address,
    city: city ?? this.city,
    state: state ?? this.state,
    zipCode: zipCode ?? this.zipCode,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    bedrooms: bedrooms ?? this.bedrooms,
    bathrooms: bathrooms ?? this.bathrooms,
    area: area ?? this.area,
    images: images ?? this.images,
    amenities: amenities ?? this.amenities,
    ownerId: ownerId ?? this.ownerId,
    ownerName: ownerName ?? this.ownerName,
    ownerContact: ownerContact ?? this.ownerContact,
    isAvailable: isAvailable ?? this.isAvailable,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}