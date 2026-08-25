/// Tiny date helpers.
///
/// Deliberately hand-written instead of pulling in the `intl` package —
/// intl's version is pinned by flutter_localizations and is a common source
/// of "version solving failed" errors for a project this small.

const List<String> _monthNames = [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

const List<String> _monthNamesFull = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

const List<String> _dayNames = [
  'Monday', 'Tuesday', 'Wednesday', 'Thursday',
  'Friday', 'Saturday', 'Sunday',
];

/// Strips the time part so two dates can be compared by calendar day.
DateTime _dayOnly(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Today", "Tomorrow", "Yesterday", "Fri", or "3 Sep".
String formatDueDate(DateTime date) {
  final today = _dayOnly(DateTime.now());
  final target = _dayOnly(date);
  final diff = target.difference(today).inDays;

  if (diff == 0) return 'Today';
  if (diff == 1) return 'Tomorrow';
  if (diff == -1) return 'Yesterday';
  if (diff > 1 && diff < 7) return _dayNames[date.weekday - 1].substring(0, 3);
  return '${date.day} ${_monthNames[date.month - 1]}';
}

/// "Monday, 25 August" — used in the header.
String formatHeaderDate(DateTime date) {
  return '${_dayNames[date.weekday - 1]}, ${date.day} '
      '${_monthNamesFull[date.month - 1]}';
}

/// Time-of-day greeting.
String greeting(DateTime now) {
  final h = now.hour;
  if (h < 12) return 'Good morning';
  if (h < 17) return 'Good afternoon';
  return 'Good evening';
}
