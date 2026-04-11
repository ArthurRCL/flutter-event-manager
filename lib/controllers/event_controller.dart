import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../core/database_helper.dart';

class EventController extends ChangeNotifier {
  List<EventModel> _events = [];

  List<EventModel> get activeEvents => _events.where((e) => !e.isCompleted).toList();
  List<EventModel> get historyEvents => _events.where((e) => e.isCompleted).toList();
  List<EventModel> get events => _events;

  EventController() {
    fetchEvents();
  }

  Future<void> fetchEvents() async {
    _events = await DatabaseHelper.instance.getEvents();
    notifyListeners();
  }

  Future<void> addEvent(EventModel event) async {
    await DatabaseHelper.instance.addEvent(event);
    await fetchEvents();
  }

  Future<void> updateEvent(EventModel updatedEvent) async {
    await DatabaseHelper.instance.updateEvent(updatedEvent);
    await fetchEvents();
  }

  Future<void> deleteEvent(String id) async {
    await DatabaseHelper.instance.deleteEvent(id);
    await fetchEvents();
  }

  Future<void> markAsCompleted(String id) async {
    final index = _events.indexWhere((e) => e.id == id);
    if (index != -1) {
      final updated = _events[index].copyWith(isCompleted: true);
      await updateEvent(updated);
    }
  }
}
