import 'package:intl/intl.dart';

class DateUtils {
  // Format date for display
  static String formatDate(DateTime date, {String format = 'MMM dd, yyyy'}) {
    return DateFormat(format).format(date);
  }

  // Format date as short string
  static String formatDateShort(DateTime date) {
    return DateFormat('MMM d').format(date);
  }

  // Format date as long string
  static String formatDateLong(DateTime date) {
    return DateFormat('EEEE, MMMM d, yyyy').format(date);
  }

  // Format only month and day
  static String formatMonthDay(DateTime date) {
    return DateFormat('MMMM d').format(date);
  }

  // Get age from birth date
  static int getAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;

    if (now.month < birthDate.month ||
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  // Get days until next birthday
  static int getDaysUntilBirthday(DateTime birthDate) {
    final now = DateTime.now();
    final nextBirthday = DateTime(
      now.year,
      birthDate.month,
      birthDate.day,
    );

    if (nextBirthday.isBefore(now)) {
      return DateTime(now.year + 1, birthDate.month, birthDate.day)
          .difference(now)
          .inDays;
    }

    return nextBirthday.difference(now).inDays;
  }

  // Get next birthday date
  static DateTime getNextBirthdayDate(DateTime birthDate) {
    final now = DateTime.now();
    var nextBirthday = DateTime(
      now.year,
      birthDate.month,
      birthDate.day,
    );

    if (nextBirthday.isBefore(now)) {
      nextBirthday = DateTime(
        now.year + 1,
        birthDate.month,
        birthDate.day,
      );
    }

    return nextBirthday;
  }

  // Check if birthday is today
  static bool isBirthdayToday(DateTime birthDate) {
    final now = DateTime.now();
    return now.month == birthDate.month && now.day == birthDate.day;
  }

  // Check if birthday is tomorrow
  static bool isBirthdayTomorrow(DateTime birthDate) {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return tomorrow.month == birthDate.month && tomorrow.day == birthDate.day;
  }

  // Get birthday status string
  static String getBirthdayStatus(DateTime birthDate) {
    final daysUntil = getDaysUntilBirthday(birthDate);

    if (daysUntil == 0) {
      return 'Today! 🎉';
    } else if (daysUntil == 1) {
      return 'Tomorrow';
    } else if (daysUntil <= 7) {
      return 'In $daysUntil days';
    } else if (daysUntil <= 30) {
      return 'In ${(daysUntil / 7).ceil()} weeks';
    } else {
      return 'In ${(daysUntil / 30).ceil()} months';
    }
  }

  // Get birthday month string
  static String getBirthdayMonth(DateTime birthDate) {
    return DateFormat('MMMM').format(birthDate);
  }

  // Get zodiac sign
  static String getZodiacSign(DateTime birthDate) {
    const zodiacSigns = {
      'Capricorn': (12, 22, 1, 19),
      'Aquarius': (1, 20, 2, 18),
      'Pisces': (2, 19, 3, 20),
      'Aries': (3, 21, 4, 19),
      'Taurus': (4, 20, 5, 20),
      'Gemini': (5, 21, 6, 20),
      'Cancer': (6, 21, 7, 22),
      'Leo': (7, 23, 8, 22),
      'Virgo': (8, 23, 9, 22),
      'Libra': (9, 23, 10, 22),
      'Scorpio': (10, 23, 11, 21),
      'Sagittarius': (11, 22, 12, 21),
    };

    for (final entry in zodiacSigns.entries) {
      final sign = entry.key;
      final (startMonth, startDay, endMonth, endDay) = entry.value;

      if ((birthDate.month == startMonth && birthDate.day >= startDay) ||
          (birthDate.month == endMonth && birthDate.day <= endDay)) {
        return sign;
      }
    }

    return 'Unknown';
  }

  // Compare two dates (same month and day, different year)
  static bool sameBirthday(DateTime date1, DateTime date2) {
    return date1.month == date2.month && date1.day == date2.day;
  }

  // Get number of days in current month
  static int getDaysInMonth(int month, int year) {
    return DateTime(year, month + 1, 0).day;
  }

  // Get first day of month (1 = Monday, 7 = Sunday)
  static int getFirstDayOfMonth(int month, int year) {
    return DateTime(year, month, 1).weekday;
  }

  // Get list of birthdays for a specific month
  static List<(int day, String reason)> getBirthdaysInMonth(
    List<DateTime> birthDates,
    int month,
    int year,
  ) {
    final birthdays = <(int day, String reason)>[];

    for (final date in birthDates) {
      if (date.month == month) {
        birthdays.add((date.day, 'Birthday'));
      }
    }

    return birthdays;
  }

  // Format relative time (e.g., "2 days ago", "in 3 days")
  static String formatRelativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) {
        return 'Tomorrow';
      }
      return 'In ${difference.inDays} days';
    } else if (difference.inDays < 0) {
      if (difference.inDays == -1) {
        return 'Yesterday';
      }
      return '${(-difference.inDays)} days ago';
    } else {
      if (difference.inHours > 0) {
        return 'In ${difference.inHours} hours';
      } else if (difference.inMinutes > 0) {
        return 'In ${difference.inMinutes} minutes';
      } else {
        return 'Just now';
      }
    }
  }

  // Parse date string in various formats
  static DateTime? parseDate(String dateString) {
    try {
      // Try ISO format first
      return DateTime.parse(dateString);
    } catch (e) {
      try {
        // Try other common formats
        return DateFormat('yyyy-MM-dd').parse(dateString);
      } catch (e) {
        return null;
      }
    }
  }

  // Get start of day
  static DateTime getStartOfDay(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day);
  }

  // Get end of day
  static DateTime getEndOfDay(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, dateTime.day, 23, 59, 59);
  }

  // Get start of month
  static DateTime getStartOfMonth(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month, 1);
  }

  // Get end of month
  static DateTime getEndOfMonth(DateTime dateTime) {
    return DateTime(dateTime.year, dateTime.month + 1, 0, 23, 59, 59);
  }
}
