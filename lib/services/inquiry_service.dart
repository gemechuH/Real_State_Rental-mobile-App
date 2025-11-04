import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:havenhome/models/inquiry.dart';
import 'package:havenhome/services/user_service.dart';

class InquiryService {
  static const String _inquiriesKey = 'inquiries';
  static List<Inquiry>? _cachedInquiries;

  static Future<List<Inquiry>> getAllInquiries() async {
    if (_cachedInquiries != null) return _cachedInquiries!;

    try {
      final prefs = await SharedPreferences.getInstance();
      final inquiriesJson = prefs.getString(_inquiriesKey);

      if (inquiriesJson != null) {
        final List<dynamic> inquiriesList = jsonDecode(inquiriesJson);
        _cachedInquiries = inquiriesList
            .map((json) {
              try {
                return Inquiry.fromJson(json);
              } catch (e) {
                print('Error parsing inquiry: $e');
                return null;
              }
            })
            .where((inquiry) => inquiry != null)
            .cast<Inquiry>()
            .toList();
        return _cachedInquiries!;
      }
    } catch (e) {
      print('Error loading inquiries: $e');
    }

    _cachedInquiries = [];
    return _cachedInquiries!;
  }

  static Future<void> _saveInquiries(List<Inquiry> inquiries) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final inquiriesJson = jsonEncode(inquiries.map((i) => i.toJson()).toList());
      await prefs.setString(_inquiriesKey, inquiriesJson);
      _cachedInquiries = inquiries;
    } catch (e) {
      print('Error saving inquiries: $e');
      rethrow;
    }
  }

  static Future<void> createInquiry({
    required String propertyId,
    required InquiryType type,
    required String message,
    required String userContact,
  }) async {
    final user = await UserService.getCurrentUser();
    if (user == null) return;

    final inquiries = await getAllInquiries();
    final newInquiry = Inquiry(
      id: 'inquiry_${DateTime.now().millisecondsSinceEpoch}',
      userId: user.id,
      propertyId: propertyId,
      type: type,
      message: message,
      userContact: userContact,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    inquiries.add(newInquiry);
    await _saveInquiries(inquiries);
  }

  static Future<List<Inquiry>> getUserInquiries() async {
    final user = await UserService.getCurrentUser();
    if (user == null) return [];

    final inquiries = await getAllInquiries();
    return inquiries.where((i) => i.userId == user.id).toList();
  }

  static Future<List<Inquiry>> getPropertyInquiries(String propertyId) async {
    final inquiries = await getAllInquiries();
    return inquiries.where((i) => i.propertyId == propertyId).toList();
  }

  static Future<void> updateInquiry(Inquiry inquiry) async {
    final inquiries = await getAllInquiries();
    final index = inquiries.indexWhere((i) => i.id == inquiry.id);
    
    if (index != -1) {
      inquiries[index] = inquiry.copyWith(updatedAt: DateTime.now());
      await _saveInquiries(inquiries);
    }
  }

  static Future<void> deleteInquiry(String inquiryId) async {
    final inquiries = await getAllInquiries();
    inquiries.removeWhere((i) => i.id == inquiryId);
    await _saveInquiries(inquiries);
  }

  static Future<void> clearUserInquiries() async {
    final user = await UserService.getCurrentUser();
    if (user == null) return;

    final inquiries = await getAllInquiries();
    inquiries.removeWhere((i) => i.userId == user.id);
    await _saveInquiries(inquiries);
  }

  static Future<void> clearCache() async {
    _cachedInquiries = null;
  }
}