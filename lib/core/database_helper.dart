import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/event_model.dart';
import '../models/user_profile.dart';

/// Camada de persistência usando SharedPreferences.
///
/// Funciona em TODAS as plataformas:
/// - Web     → localStorage do browser (persiste entre recarregamentos)
/// - Android → SharedPreferences nativo
/// - iOS     → NSUserDefaults
/// - Windows → arquivo de preferências local
class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static const _eventsKey = 'events_data';
  static const _profileKey = 'profile_data';

  static const _defaultProfile = {
    'id': '1',
    'name': 'Admin User',
    'email': 'admin@indieevents.com',
    'bio': 'Administrador do sistema de eventos',
  };

  // ═══════════════════════════════════════════════════════════════════════════
  //  EVENTOS
  // ═══════════════════════════════════════════════════════════════════════════

  Future<List<EventModel>> getEvents() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_eventsKey);
    if (raw == null) return [];

    final List<dynamic> list = jsonDecode(raw);
    return list
        .map((e) => EventModel.fromMap(Map<String, dynamic>.from(e)))
        .toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  Future<void> _saveEvents(List<EventModel> events) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_eventsKey, jsonEncode(events.map((e) => e.toMap()).toList()));
  }

  Future<void> addEvent(EventModel event) async {
    final events = await getEvents();
    events.add(event);
    await _saveEvents(events);
  }

  Future<void> updateEvent(EventModel event) async {
    final events = await getEvents();
    final idx = events.indexWhere((e) => e.id == event.id);
    if (idx != -1) {
      events[idx] = event;
    } else {
      events.add(event);
    }
    await _saveEvents(events);
  }

  Future<void> deleteEvent(String id) async {
    final events = await getEvents();
    events.removeWhere((e) => e.id == id);
    await _saveEvents(events);
  }

  // ═══════════════════════════════════════════════════════════════════════════
  //  PERFIL
  // ═══════════════════════════════════════════════════════════════════════════

  Future<UserProfile> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profileKey);
    if (raw == null) {
      // Primeira vez: salva e retorna o perfil padrão
      await prefs.setString(_profileKey, jsonEncode(_defaultProfile));
      return UserProfile.fromMap(_defaultProfile);
    }
    return UserProfile.fromMap(Map<String, dynamic>.from(jsonDecode(raw)));
  }

  Future<void> updateProfile(UserProfile profile) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(profile.toMap()));
  }
}
