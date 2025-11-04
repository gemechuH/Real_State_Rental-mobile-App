import 'package:havenhome/models/property.dart';

class SearchFilter {
  final String? query;
  final PropertyType? type;
  final PropertyStatus? status;
  final double? minPrice;
  final double? maxPrice;
  final String? city;
  final String? state;
  final int? minBedrooms;
  final int? maxBedrooms;
  final int? minBathrooms;
  final int? maxBathrooms;
  final double? minArea;
  final double? maxArea;
  final List<String> amenities;
  final List<RentalPeriod> rentalPeriods;

  SearchFilter({
    this.query,
    this.type,
    this.status,
    this.minPrice,
    this.maxPrice,
    this.city,
    this.state,
    this.minBedrooms,
    this.maxBedrooms,
    this.minBathrooms,
    this.maxBathrooms,
    this.minArea,
    this.maxArea,
    this.amenities = const [],
    this.rentalPeriods = const [],
  });

  bool get isEmpty =>
      query == null &&
      type == null &&
      status == null &&
      minPrice == null &&
      maxPrice == null &&
      city == null &&
      state == null &&
      minBedrooms == null &&
      maxBedrooms == null &&
      minBathrooms == null &&
      maxBathrooms == null &&
      minArea == null &&
      maxArea == null &&
      amenities.isEmpty &&
      rentalPeriods.isEmpty;

  Map<String, dynamic> toJson() => {
    'query': query,
    'type': type?.name,
    'status': status?.name,
    'minPrice': minPrice,
    'maxPrice': maxPrice,
    'city': city,
    'state': state,
    'minBedrooms': minBedrooms,
    'maxBedrooms': maxBedrooms,
    'minBathrooms': minBathrooms,
    'maxBathrooms': maxBathrooms,
    'minArea': minArea,
    'maxArea': maxArea,
    'amenities': amenities,
    'rentalPeriods': rentalPeriods.map((p) => p.name).toList(),
  };

  factory SearchFilter.fromJson(Map<String, dynamic> json) => SearchFilter(
    query: json['query'],
    type: json['type'] != null
        ? PropertyType.values.firstWhere((t) => t.name == json['type'])
        : null,
    status: json['status'] != null
        ? PropertyStatus.values.firstWhere((s) => s.name == json['status'])
        : null,
    minPrice: json['minPrice']?.toDouble(),
    maxPrice: json['maxPrice']?.toDouble(),
    city: json['city'],
    state: json['state'],
    minBedrooms: json['minBedrooms'],
    maxBedrooms: json['maxBedrooms'],
    minBathrooms: json['minBathrooms'],
    maxBathrooms: json['maxBathrooms'],
    minArea: json['minArea']?.toDouble(),
    maxArea: json['maxArea']?.toDouble(),
    amenities: List<String>.from(json['amenities'] ?? []),
    rentalPeriods: (json['rentalPeriods'] as List?)
        ?.map((p) => RentalPeriod.values.firstWhere((r) => r.name == p))
        .toList() ?? [],
  );

  SearchFilter copyWith({
    String? query,
    PropertyType? type,
    PropertyStatus? status,
    double? minPrice,
    double? maxPrice,
    String? city,
    String? state,
    int? minBedrooms,
    int? maxBedrooms,
    int? minBathrooms,
    int? maxBathrooms,
    double? minArea,
    double? maxArea,
    List<String>? amenities,
    List<RentalPeriod>? rentalPeriods,
  }) => SearchFilter(
    query: query ?? this.query,
    type: type ?? this.type,
    status: status ?? this.status,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    city: city ?? this.city,
    state: state ?? this.state,
    minBedrooms: minBedrooms ?? this.minBedrooms,
    maxBedrooms: maxBedrooms ?? this.maxBedrooms,
    minBathrooms: minBathrooms ?? this.minBathrooms,
    maxBathrooms: maxBathrooms ?? this.maxBathrooms,
    minArea: minArea ?? this.minArea,
    maxArea: maxArea ?? this.maxArea,
    amenities: amenities ?? this.amenities,
    rentalPeriods: rentalPeriods ?? this.rentalPeriods,
  );
}