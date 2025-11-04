import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:havenhome/models/property.dart';
import 'package:havenhome/models/search_filter.dart';

class PropertyService {
  static const String _propertiesKey = 'properties';
  static List<Property>? _cachedProperties;

  static Future<void> _initializeSampleProperties() async {
    final sampleProperties = [
      Property(
        id: 'property_1',
        title: 'Modern Downtown Apartment',
        description: 'Beautiful modern apartment in the heart of downtown with stunning city views. Features high-end finishes, floor-to-ceiling windows, and premium amenities.',
        type: PropertyType.apartment,
        status: PropertyStatus.forRent,
        price: 2500,
        availableRentalPeriods: [RentalPeriod.monthly, RentalPeriod.weekly],
        address: '123 Main Street, Unit 15A',
        city: 'New York',
        state: 'NY',
        zipCode: '10001',
        latitude: 40.7128,
        longitude: -74.0060,
        bedrooms: 2,
        bathrooms: 2,
        area: 1200,
        images: [
          'assets/images/Modern_house_exterior_null_1761681924829.jpg',
          'assets/images/Modern_condo_living_room_null_1761681930062.jpg',
          'assets/images/Luxury_bedroom_interior_null_1761681930899.jpg',
        ],
        amenities: ['Gym', 'Pool', 'Parking', 'Balcony', 'Air Conditioning'],
        ownerId: 'owner_1',
        ownerName: 'Sarah Johnson',
        ownerContact: 'sarah.j@realty.com',
        createdAt: DateTime.now().subtract(const Duration(days: 15)),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Property(
        id: 'property_2',
        title: 'Luxury Villa with Pool',
        description: 'Stunning luxury villa featuring a private pool, spacious gardens, and premium finishes throughout. Perfect for families seeking comfort and elegance.',
        type: PropertyType.villa,
        status: PropertyStatus.forSale,
        price: 850000,
        address: '456 Oak Lane',
        city: 'Beverly Hills',
        state: 'CA',
        zipCode: '90210',
        latitude: 34.0736,
        longitude: -118.4004,
        bedrooms: 4,
        bathrooms: 3,
        area: 3200,
        images: [
          'assets/images/Contemporary_villa_null_1761681927113.jpg',
          'assets/images/Penthouse_terrace_null_1761681935146.jpg',
          'assets/images/Modern_kitchen_design_null_1761681931970.jpg',
        ],
        amenities: ['Pool', 'Garden', 'Garage', 'Security System', 'Fireplace'],
        ownerId: 'owner_2',
        ownerName: 'Michael Chen',
        ownerContact: 'michael.chen@luxuryrealty.com',
        createdAt: DateTime.now().subtract(const Duration(days: 8)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Property(
        id: 'property_3',
        title: 'Cozy Studio Apartment',
        description: 'Perfect studio apartment for young professionals. Compact yet functional design with modern amenities and great location near public transport.',
        type: PropertyType.studio,
        status: PropertyStatus.forRent,
        price: 1200,
        availableRentalPeriods: [RentalPeriod.monthly, RentalPeriod.weekly, RentalPeriod.daily],
        address: '789 Pine Street, Apt 3B',
        city: 'San Francisco',
        state: 'CA',
        zipCode: '94102',
        latitude: 37.7749,
        longitude: -122.4194,
        bedrooms: 1,
        bathrooms: 1,
        area: 450,
        images: [
          'assets/images/Urban_loft_apartment_null_1761681928022.jpg',
          'assets/images/Elegant_bathroom_null_1761681932947.jpg',
        ],
        amenities: ['WiFi', 'Laundry', 'Near Transit', 'Pet Friendly'],
        ownerId: 'owner_3',
        ownerName: 'Emma Rodriguez',
        ownerContact: 'emma.rodriguez@cityapts.com',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now(),
      ),
      Property(
        id: 'property_4',
        title: 'Suburban Family House',
        description: 'Spacious family home in quiet suburban neighborhood. Features large backyard, modern kitchen, and excellent schools nearby.',
        type: PropertyType.house,
        status: PropertyStatus.both,
        price: 2800,
        salePrice: 485000,
        availableRentalPeriods: [RentalPeriod.monthly, RentalPeriod.yearly],
        address: '321 Maple Drive',
        city: 'Austin',
        state: 'TX',
        zipCode: '73301',
        latitude: 30.2672,
        longitude: -97.7431,
        bedrooms: 3,
        bathrooms: 2,
        area: 2100,
        images: [
          'assets/images/Suburban_family_home_null_1761681928935.jpg',
          'assets/images/Modern_kitchen_design_null_1761681931970.jpg',
          'assets/images/Luxury_bedroom_interior_null_1761681930899.jpg',
        ],
        amenities: ['Backyard', 'Garage', 'Dishwasher', 'Near Schools', 'Shopping Centers'],
        ownerId: 'owner_4',
        ownerName: 'David Wilson',
        ownerContact: 'david.wilson@suburbanrealty.com',
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Property(
        id: 'property_5',
        title: 'Luxury Penthouse',
        description: 'Exclusive penthouse with panoramic city views, private terrace, and premium amenities. The epitome of luxury urban living.',
        type: PropertyType.apartment,
        status: PropertyStatus.forRent,
        price: 5500,
        availableRentalPeriods: [RentalPeriod.monthly],
        address: '100 Sky Tower, Floor 45',
        city: 'Miami',
        state: 'FL',
        zipCode: '33101',
        latitude: 25.7617,
        longitude: -80.1918,
        bedrooms: 3,
        bathrooms: 3,
        area: 2500,
        images: [
          'assets/images/Luxury_apartment_interior_null_1761681926323.jpg',
          'assets/images/Penthouse_terrace_null_1761681935146.jpg',
          'assets/images/Elegant_bathroom_null_1761681932947.jpg',
        ],
        amenities: ['Terrace', 'City Views', 'Concierge', 'Valet Parking', 'Rooftop Pool'],
        ownerId: 'owner_5',
        ownerName: 'Isabella Martinez',
        ownerContact: 'isabella.martinez@luxuryliving.com',
        createdAt: DateTime.now().subtract(const Duration(days: 20)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];

    await _saveProperties(sampleProperties);
  }

  static Future<List<Property>> getAllProperties() async {
    if (_cachedProperties != null) return _cachedProperties!;

    try {
      final prefs = await SharedPreferences.getInstance();
      final propertiesJson = prefs.getString(_propertiesKey);

      if (propertiesJson != null) {
        final List<dynamic> propertiesList = jsonDecode(propertiesJson);
        _cachedProperties = propertiesList
            .map((json) {
              try {
                return Property.fromJson(json);
              } catch (e) {
                print('Error parsing property: $e');
                return null;
              }
            })
            .where((property) => property != null)
            .cast<Property>()
            .toList();
        
        if (_cachedProperties!.isNotEmpty) {
          return _cachedProperties!;
        }
      }
    } catch (e) {
      print('Error loading properties: $e');
    }

    await _initializeSampleProperties();
    return _cachedProperties ?? [];
  }

  static Future<void> _saveProperties(List<Property> properties) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final propertiesJson = jsonEncode(properties.map((p) => p.toJson()).toList());
      await prefs.setString(_propertiesKey, propertiesJson);
      _cachedProperties = properties;
    } catch (e) {
      print('Error saving properties: $e');
      rethrow;
    }
  }

  static Future<Property?> getPropertyById(String id) async {
    final properties = await getAllProperties();
    try {
      return properties.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  static Future<List<Property>> searchProperties(SearchFilter filter) async {
    final properties = await getAllProperties();
    
    return properties.where((property) {
      if (filter.query != null && filter.query!.isNotEmpty) {
        final query = filter.query!.toLowerCase();
        if (!property.title.toLowerCase().contains(query) &&
            !property.description.toLowerCase().contains(query) &&
            !property.city.toLowerCase().contains(query) &&
            !property.address.toLowerCase().contains(query)) {
          return false;
        }
      }

      if (filter.type != null && property.type != filter.type) return false;
      if (filter.status != null && property.status != filter.status && property.status != PropertyStatus.both) return false;
      
      if (filter.minPrice != null) {
        if (property.status == PropertyStatus.forSale) {
          if (property.salePrice == null || property.salePrice! < filter.minPrice!) return false;
        } else if (property.price < filter.minPrice!) return false;
      }
      
      if (filter.maxPrice != null) {
        if (property.status == PropertyStatus.forSale) {
          if (property.salePrice == null || property.salePrice! > filter.maxPrice!) return false;
        } else if (property.price > filter.maxPrice!) return false;
      }

      if (filter.city != null && !property.city.toLowerCase().contains(filter.city!.toLowerCase())) return false;
      if (filter.state != null && !property.state.toLowerCase().contains(filter.state!.toLowerCase())) return false;
      
      if (filter.minBedrooms != null && property.bedrooms < filter.minBedrooms!) return false;
      if (filter.maxBedrooms != null && property.bedrooms > filter.maxBedrooms!) return false;
      if (filter.minBathrooms != null && property.bathrooms < filter.minBathrooms!) return false;
      if (filter.maxBathrooms != null && property.bathrooms > filter.maxBathrooms!) return false;
      
      if (filter.minArea != null && property.area < filter.minArea!) return false;
      if (filter.maxArea != null && property.area > filter.maxArea!) return false;

      if (filter.amenities.isNotEmpty) {
        final hasAllAmenities = filter.amenities.every(
          (amenity) => property.amenities.any(
            (propAmenity) => propAmenity.toLowerCase().contains(amenity.toLowerCase()),
          ),
        );
        if (!hasAllAmenities) return false;
      }

      if (filter.rentalPeriods.isNotEmpty) {
        final hasMatchingPeriod = filter.rentalPeriods.any(
          (period) => property.availableRentalPeriods.contains(period),
        );
        if (!hasMatchingPeriod) return false;
      }

      return true;
    }).toList();
  }

  static Future<List<Property>> getFeaturedProperties() async {
    final properties = await getAllProperties();
    return properties.take(3).toList();
  }

  static Future<List<Property>> getRecentProperties() async {
    final properties = await getAllProperties();
    properties.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return properties.take(5).toList();
  }

  static Future<void> clearCache() async {
    _cachedProperties = null;
  }
}