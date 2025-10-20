import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dog_walking_app/schedule_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheduleService = Provider.of<ScheduleService>(context);
    final availableSlots = [
      ...scheduleService.weeklySchedule.entries
          .where((entry) => entry.value)
          .map((entry) => entry.key),
      ...scheduleService.weekendAvailability,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reservar un Paseo'),
        actions: [
          IconButton(
            icon: const Icon(Icons.admin_panel_settings),
            onPressed: () {
              Navigator.pushNamed(context, '/admin');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12.0),
              color: Colors.amber.shade100,
              child: const Text(
                'Servicio disponible únicamente en el sector norte de Quito (de El Bosque a El Condado).',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Horarios Disponibles:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: availableSlots.length,
                itemBuilder: (context, index) {
                  final slot = availableSlots[index];
                  return Card(
                    child: ListTile(
                      title: Text(slot),
                      trailing: ElevatedButton(
                        onPressed: () {
                          _showBookingConfirmationDialog(
                              context, scheduleService, slot);
                        },
                        child: const Text('Reservar'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBookingConfirmationDialog(
      BuildContext context, ScheduleService scheduleService, String slot) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Confirmar Reserva'),
          content: Text('¿Estás seguro de que quieres reservar el horario: $slot?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                scheduleService.removeSlot(slot);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('¡Reserva confirmada!'),
                  ),
                );
              },
              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );
  }
}
