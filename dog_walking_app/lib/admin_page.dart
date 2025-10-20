import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dog_walking_app/schedule_service.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheduleService = Provider.of<ScheduleService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestionar Disponibilidad'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Horario Fijo Semanal:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...scheduleService.weeklySchedule.keys.map((day) {
              return CheckboxListTile(
                title: Text(day),
                value: scheduleService.weeklySchedule[day],
                onChanged: (bool? value) {
                  scheduleService.toggleWeeklySlot(day);
                },
              );
            }).toList(),
            const SizedBox(height: 20),
            const Text(
              'Disponibilidad Fin de Semana:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ...scheduleService.weekendAvailability.map((time) => ListTile(
                  title: Text(time),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      scheduleService.removeSlot(time);
                    },
                  ),
                )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                _showAddWeekendSlotDialog(context, scheduleService);
              },
              child: const Text('Añadir Horario de Fin de Semana'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddWeekendSlotDialog(
      BuildContext context, ScheduleService scheduleService) {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Añadir Horario de Fin de Semana'),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: 'Ej: Sábado 10:00 AM',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  scheduleService.addWeekendSlot(controller.text);
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Añadir'),
            ),
          ],
        );
      },
    );
  }
}
