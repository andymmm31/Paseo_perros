import 'package:flutter/foundation.dart';

class ScheduleService extends ChangeNotifier {
  // Horario fijo de Lunes a Viernes a las 5:30 PM
  final Map<String, bool> _weeklySchedule = {
    'Lunes 5:30 PM': true,
    'Martes 5:30 PM': true,
    'Miércoles 5:30 PM': true,
    'Jueves 5:30 PM': true,
    'Viernes 5:30 PM': true,
  };

  // Lista para la disponibilidad del fin de semana
  final List<String> _weekendAvailability = [];

  Map<String, bool> get weeklySchedule => _weeklySchedule;
  List<String> get weekendAvailability => _weekendAvailability;

  void toggleWeeklySlot(String day) {
    if (_weeklySchedule.containsKey(day)) {
      _weeklySchedule[day] = !_weeklySchedule[day]!;
      notifyListeners();
    }
  }

  void addWeekendSlot(String time) {
    _weekendAvailability.add(time);
    notifyListeners();
  }

  void removeSlot(String time) {
    if (_weeklySchedule.containsKey(time)) {
      toggleWeeklySlot(time);
    } else if (_weekendAvailability.contains(time)) {
      _weekendAvailability.remove(time);
    }
    notifyListeners();
  }
}
