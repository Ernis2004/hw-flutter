import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget {
  final VoidCallback onToggleLanguage;

  const CalendarPage({
    super.key,
    required this.onToggleLanguage,
  });

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime selectedDay = DateTime.now();
  DateTime focusedDay = DateTime.now();

  final Map<DateTime, List<String>> events = {};

  List<String> getEventsForDay(DateTime day) {
    final key = DateTime(
      day.year,
      day.month,
      day.day,
    );

    return events[key] ?? [];
  }

  void addEvent() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Новое событие'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Название события',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                final key = DateTime(
                  selectedDay.year,
                  selectedDay.month,
                  selectedDay.day,
                );

                setState(() {
                  events.putIfAbsent(key, () => []);
                  events[key]!.add(controller.text);
                });
              }

              Navigator.pop(context);
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }

  void editEvent(int index) {
    final key = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
    );

    final controller = TextEditingController(
      text: events[key]![index],
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Редактировать'),
        content: TextField(
          controller: controller,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Отмена'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                events[key]![index] = controller.text;
              });

              Navigator.pop(context);
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  void deleteEvent(int index) {
    final key = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
    );

    setState(() {
      events[key]!.removeAt(index);

      if (events[key]!.isEmpty) {
        events.remove(key);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final dayEvents = getEventsForDay(selectedDay);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Календарь'),
        actions: [
          IconButton(
            onPressed: widget.onToggleLanguage,
            icon: const Icon(Icons.language),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addEvent,
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          TableCalendar(
            locale:
                Localizations.localeOf(context).languageCode,
            firstDay: DateTime.utc(2020),
            lastDay: DateTime.utc(2030),
            focusedDay: focusedDay,

            selectedDayPredicate: (day) {
              return isSameDay(day, selectedDay);
            },

            onDaySelected: (selected, focused) {
              setState(() {
                selectedDay = selected;
                focusedDay = focused;
              });
            },

            eventLoader: getEventsForDay,
          ),

          const SizedBox(height: 15),

          Text(
            'Выбранная дата: '
            '${selectedDay.day}.${selectedDay.month}.${selectedDay.year}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: dayEvents.isEmpty
                ? const Center(
                    child: Text(
                      'На эту дату событий нет',
                    ),
                  )
                : ListView.builder(
                    itemCount: dayEvents.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.all(8),
                        child: ListTile(
                          leading:
                              const Icon(Icons.event),

                          title: Text(
                            dayEvents[index],
                          ),

                          trailing: Row(
                            mainAxisSize:
                                MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit),
                                onPressed: () {
                                  editEvent(index);
                                },
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete),
                                onPressed: () {
                                  deleteEvent(index);
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}