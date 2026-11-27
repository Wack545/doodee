import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomCalendarPickerDialog extends StatefulWidget {
  final DateTime? initialDate;

  const CustomCalendarPickerDialog({super.key, this.initialDate});

  @override
  State<CustomCalendarPickerDialog> createState() => _CustomCalendarPickerDialogState();
}

class _CustomCalendarPickerDialogState extends State<CustomCalendarPickerDialog> {
  late DateTime? _selectedDate;
  late DateTime _displayedMonth;

  final List<String> _weekDays = const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

  final List<String> _monthNames = const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate ?? DateTime(2026, 7, 9);
    _displayedMonth = DateTime(_selectedDate!.year, _selectedDate!.month, 1);
  }

  void _changeMonth(int offset) {
    setState(() {
      _displayedMonth = DateTime(_displayedMonth.year, _displayedMonth.month + offset, 1);
    });
  }

  List<_CalendarDayItem> _generateCalendarDays() {
    final firstDayOfMonth = DateTime(_displayedMonth.year, _displayedMonth.month, 1);
    final leadingDays = firstDayOfMonth.weekday - 1;
    final startDate = firstDayOfMonth.subtract(Duration(days: leadingDays));

    return List.generate(35, (index) {
      final date = startDate.add(Duration(days: index));
      final isCurrentMonth =
          date.year == _displayedMonth.year && date.month == _displayedMonth.month;
      final isSelected = _selectedDate != null &&
          date.year == _selectedDate!.year &&
          date.month == _selectedDate!.month &&
          date.day == _selectedDate!.day;

      return _CalendarDayItem(
        date: date,
        isCurrentMonth: isCurrentMonth,
        isSelected: isSelected,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final monthTitle = '${_monthNames[_displayedMonth.month - 1]} ${_displayedMonth.year}';
    final calendarDays = _generateCalendarDays();

    return Dialog(
      backgroundColor: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.chevron_left_rounded,
                    size: 24,
                    color: AppColors.textDark,
                  ),
                  onPressed: () => _changeMonth(-1),
                ),
                Text(
                  monthTitle,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.filterOrange,
                  ),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.chevron_right_rounded,
                    size: 24,
                    color: AppColors.textDark,
                  ),
                  onPressed: () => _changeMonth(1),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: _weekDays
                  .map(
                    (day) => Expanded(
                      child: Center(
                        child: Text(
                          day,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFFB0B0B5),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: calendarDays.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 1.0,
              ),
              itemBuilder: (context, index) {
                final item = calendarDays[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => Navigator.pop(context, item.date),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: item.isSelected ? AppColors.selectedDateBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${item.date.day}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: item.isSelected || item.isCurrentMonth
                            ? FontWeight.w500
                            : FontWeight.w400,
                        color: item.isSelected
                            ? AppColors.filterOrange
                            : item.isCurrentMonth
                                ? AppColors.textDark
                                : const Color(0xFFBDBDC2),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CalendarDayItem {
  final DateTime date;
  final bool isCurrentMonth;
  final bool isSelected;

  const _CalendarDayItem({
    required this.date,
    required this.isCurrentMonth,
    required this.isSelected,
  });
}