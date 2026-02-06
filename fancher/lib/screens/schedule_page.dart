import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../db_helper.dart';
import '../models/activity.dart';

/// Schedule page showing a calendar and saved activities.
class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, List<Activity>> _events = {};

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final dbHelper = DatabaseHelper();
    final maps = await dbHelper.getActivities();
    final activities = maps.map((e) => Activity.fromMap(e)).toList();

    final Map<DateTime, List<Activity>> events = {};
    for (var act in activities) {
      // Add Performance Time
      final perfDate = DateTime.utc(
        act.performanceTime.year,
        act.performanceTime.month,
        act.performanceTime.day,
      );
      if (events[perfDate] == null) {
        events[perfDate] = [];
      }
      events[perfDate]!.add(act);

      // Add Booking Time
      final bookDate = DateTime.utc(
        act.bookingTime.year,
        act.bookingTime.month,
        act.bookingTime.day,
      );
      if (events[bookDate] == null) {
        events[bookDate] = [];
      }
      // Avoid adding the same activity twice if dates are the same (unlikely but possible)
      if (!events[bookDate]!.contains(act)) {
        events[bookDate]!.add(act);
      }
    }

    if (mounted) {
      setState(() {
        _events = events;
      });
    }
  }

  List<Activity> _getEventsForDay(DateTime day) {
    final date = DateTime.utc(day.year, day.month, day.day);
    return _events[date] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '我的規劃',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: Colors.purple,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              '追蹤你的追星行程',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TableCalendar(
                  focusedDay: _focusedDay,
                  firstDay: DateTime.utc(2020, 1, 1),
                  lastDay: DateTime.utc(2030, 12, 31),
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  eventLoader: _getEventsForDay,
                  calendarFormat: CalendarFormat.month,
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                  calendarBuilders: CalendarBuilders(
                    markerBuilder: (context, day, events) {
                      if (events.isEmpty) return null;
                      
                      bool hasPerformance = false;
                      bool hasBooking = false;

                      for (var item in events) {
                        if (item is Activity) {
                          if (isSameDay(day, item.performanceTime)) hasPerformance = true;
                          if (isSameDay(day, item.bookingTime)) hasBooking = true;
                        }
                      }

                      List<Widget> markers = [];
                      if (hasPerformance) {
                        markers.add(
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Colors.purple,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      }
                      if (hasBooking) {
                        markers.add(
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 1.5),
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: Colors.redAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        );
                      }

                      return Positioned(
                        bottom: 1,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: markers,
                        ),
                      );
                    },
                  ),
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Colors.purple.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: const BoxDecoration(
                      color: Colors.purple,
                      shape: BoxShape.circle,
                    ),
                    weekendTextStyle: const TextStyle(color: Colors.purple),
                    // Remove default markerDecoration since we use markerBuilder
                    // markerDecoration: ... 
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Legend
            Row(
              children: [
                _buildLegendItem(Colors.orange, '行程'),
                const SizedBox(width: 12),
                _buildLegendItem(Colors.redAccent, '搶票日'),
                const SizedBox(width: 12),
                _buildLegendItem(Colors.purple, '演出日'),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              '活動 Checklist',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (_selectedDay != null && _getEventsForDay(_selectedDay!).isNotEmpty)
              Column(
                children: _getEventsForDay(_selectedDay!).map((activity) {
                  final selectedDate = DateTime.utc(
                      _selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
                  final isPerfDay = isSameDay(selectedDate, activity.performanceTime);
                  final isBookDay = isSameDay(selectedDate, activity.bookingTime);

                  String dayLabel = '';
                  Color labelColor = Colors.grey;

                  if (isPerfDay) {
                    dayLabel = '演出日';
                    labelColor = Colors.purple;
                  } else if (isBookDay) {
                    dayLabel = '搶票日';
                    labelColor = Colors.redAccent;
                  }

                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: activity.isAsset
                            ? Image.asset(activity.imageUrl,
                                width: 50, height: 50, fit: BoxFit.cover)
                            : Image.network(activity.imageUrl,
                                width: 50, height: 50, fit: BoxFit.cover),
                      ),
                      title: Text(activity.title),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(activity.subtitle),
                          if (dayLabel.isNotEmpty)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: labelColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: labelColor),
                              ),
                              child: Text(
                                dayLabel,
                                style: TextStyle(
                                  color: labelColor,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              )
            else
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Text(
                        '還沒有規劃的活動\n前往資訊頁面加入活動吧！',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
