class Formatting {
  const Formatting._();

  static const List<String> _weekdays = <String>[
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const List<String> _months = <String>[
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  static String greeting(DateTime time) {
    final hour = time.hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  static String fullDate(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    return '$weekday, ${date.day} ${_months[date.month - 1]}';
  }

  static String shortDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]}';

  static String wateringLabel(int daysUntilWatering) {
    if (daysUntilWatering < -1) {
      return '${-daysUntilWatering} days overdue';
    }
    if (daysUntilWatering == -1) return '1 day overdue';
    if (daysUntilWatering == 0) return 'Water today';
    if (daysUntilWatering == 1) return 'Water tomorrow';
    return 'Water in $daysUntilWatering days';
  }

  static String plantCountLabel(int count) =>
      count == 1 ? '1 plant' : '$count plants';
}
