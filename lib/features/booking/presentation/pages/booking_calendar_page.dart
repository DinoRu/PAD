import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

class BookingCalendarPage extends StatefulWidget {
  final String propertyTitle;
  final String propertyPrice;

  const BookingCalendarPage({
    super.key,
    required this.propertyTitle,
    required this.propertyPrice,
  });

  @override
  State<BookingCalendarPage> createState() => _BookingCalendarPageState();
}

class _BookingCalendarPageState extends State<BookingCalendarPage>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;

  // Dates non disponibles (exemple)
  final Set<DateTime> _unavailableDates = {
    DateTime(2025, 1, 15),
    DateTime(2025, 1, 16),
    DateTime(2025, 1, 17),
    DateTime(2025, 1, 25),
    DateTime(2025, 1, 26),
  };

  @override
  void initState() {
    super.initState();
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController.forward();
  }

  @override
  void dispose() {
    _slideController.dispose();
    super.dispose();
  }

  bool _isDateUnavailable(DateTime day) {
    return _unavailableDates.any((date) => isSameDay(date, day));
  }

  bool _isDateInRange(DateTime day) {
    if (_selectedStartDate == null || _selectedEndDate == null) return false;
    return day.isAfter(_selectedStartDate!.subtract(const Duration(days: 1))) &&
        day.isBefore(_selectedEndDate!.add(const Duration(days: 1)));
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (_isDateUnavailable(selectedDay)) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Cette date n\'est pas disponible'),
          backgroundColor: Color(0xFFFF5252),
        ),
      );
      return;
    }

    setState(() {
      _focusedDay = focusedDay;

      if (_selectedStartDate == null ||
          (_selectedEndDate != null &&
              !isSameDay(selectedDay, _selectedEndDate))) {
        _selectedStartDate = selectedDay;
        _selectedEndDate = null;
      } else if (_selectedStartDate != null && _selectedEndDate == null) {
        if (selectedDay.isAfter(_selectedStartDate!)) {
          _selectedEndDate = selectedDay;
        } else {
          _selectedStartDate = selectedDay;
          _selectedEndDate = null;
        }
      }
    });

    HapticFeedback.lightImpact();
  }

  int get _numberOfDays {
    if (_selectedStartDate == null || _selectedEndDate == null) return 0;
    return _selectedEndDate!.difference(_selectedStartDate!).inDays + 1;
  }

  String get _totalPrice {
    if (_numberOfDays == 0) return '0';
    final price = int.parse(widget.propertyPrice.replaceAll('.', ''));
    final total = (price / 30 * _numberOfDays).round();
    return NumberFormat('#,###').format(total).replaceAll(',', '.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Sélectionner les dates',
          style: TextStyle(
            color: Color(0xFF2E3E5C),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Color(0xFF2E3E5C)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Calendrier
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Instructions
                  Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF4A90E2).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline_rounded,
                              color: Color(0xFF4A90E2),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Sélectionnez votre date d\'arrivée et de départ',
                                style: TextStyle(
                                  color: const Color(
                                    0xFF2E3E5C,
                                  ).withOpacity(0.8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms)
                      .slideX(begin: -0.1, end: 0),

                  // Calendrier
                  Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: TableCalendar(
                          firstDay: DateTime.now(),
                          lastDay: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                          focusedDay: _focusedDay,
                          calendarFormat: _calendarFormat,
                          startingDayOfWeek: StartingDayOfWeek.monday,
                          availableCalendarFormats: const {
                            CalendarFormat.month: 'Mois',
                          },

                          // Style
                          calendarStyle: CalendarStyle(
                            outsideDaysVisible: false,
                            weekendTextStyle: const TextStyle(
                              color: Color(0xFF2E3E5C),
                            ),

                            // Dates sélectionnées
                            selectedDecoration: const BoxDecoration(
                              color: Color(0xFF4A90E2),
                              shape: BoxShape.circle,
                            ),

                            // Dates dans la plage
                            rangeStartDecoration: const BoxDecoration(
                              color: Color(0xFF4A90E2),
                              shape: BoxShape.circle,
                            ),
                            rangeEndDecoration: const BoxDecoration(
                              color: Color(0xFF4A90E2),
                              shape: BoxShape.circle,
                            ),
                            rangeHighlightColor: const Color(
                              0xFF4A90E2,
                            ).withOpacity(0.1),
                            withinRangeTextStyle: const TextStyle(
                              color: Color(0xFF2E3E5C),
                            ),

                            // Dates non disponibles
                            disabledTextStyle: TextStyle(
                              color: Colors.grey[400],
                            ),

                            // Today
                            todayDecoration: BoxDecoration(
                              color: const Color(0xFF4A90E2).withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            todayTextStyle: const TextStyle(
                              color: Color(0xFF2E3E5C),
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          headerStyle: const HeaderStyle(
                            formatButtonVisible: false,
                            titleCentered: true,
                            titleTextStyle: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E3E5C),
                            ),
                            leftChevronIcon: Icon(
                              Icons.chevron_left_rounded,
                              color: Color(0xFF4A90E2),
                            ),
                            rightChevronIcon: Icon(
                              Icons.chevron_right_rounded,
                              color: Color(0xFF4A90E2),
                            ),
                          ),

                          selectedDayPredicate: (day) {
                            return isSameDay(_selectedStartDate, day) ||
                                isSameDay(_selectedEndDate, day);
                          },

                          rangeStartDay: _selectedStartDate,
                          rangeEndDay: _selectedEndDate,

                          calendarBuilders: CalendarBuilders(
                            // Dates non disponibles
                            defaultBuilder: (context, day, focusedDay) {
                              if (_isDateUnavailable(day)) {
                                return Center(
                                  child: Container(
                                    width: 35,
                                    height: 35,
                                    decoration: BoxDecoration(
                                      color: Colors.red.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${day.day}',
                                        style: TextStyle(
                                          color: Colors.red[400],
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }
                              return null;
                            },
                          ),

                          onDaySelected: _onDaySelected,
                          onFormatChanged: (format) {
                            setState(() {
                              _calendarFormat = format;
                            });
                          },
                          onPageChanged: (focusedDay) {
                            _focusedDay = focusedDay;
                          },
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 600.ms, delay: 200.ms)
                      .scale(begin: const Offset(0.95, 0.95)),

                  // Légende
                  Container(
                        margin: const EdgeInsets.all(20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8F9FA),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildLegendItem(
                              color: const Color(0xFF4A90E2),
                              label: 'Sélectionné',
                            ),
                            _buildLegendItem(
                              color: const Color(0xFF4A90E2).withOpacity(0.1),
                              label: 'Plage',
                            ),
                            _buildLegendItem(
                              color: Colors.red.withOpacity(0.1),
                              label: 'Non disponible',
                              strikeThrough: true,
                            ),
                          ],
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 400.ms)
                      .slideY(begin: 0.1, end: 0),
                ],
              ),
            ),
          ),

          // Bottom section avec prix
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Column(
              children: [
                // Dates sélectionnées
                if (_selectedStartDate != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Arrivée',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              DateFormat('dd MMM').format(_selectedStartDate!),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E3E5C),
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0xFF4A90E2),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              'Départ',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            Text(
                              _selectedEndDate != null
                                  ? DateFormat(
                                      'dd MMM',
                                    ).format(_selectedEndDate!)
                                  : '—',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2E3E5C),
                              ),
                            ),
                          ],
                        ),

                        if (_numberOfDays > 0)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF4A90E2).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '$_numberOfDays jours',
                              style: const TextStyle(
                                color: Color(0xFF4A90E2),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                // Prix total
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Prix total',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                        Text(
                          '$_totalPrice FCFA',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E3E5C),
                          ),
                        ),
                        if (_numberOfDays > 0)
                          Text(
                            'Pour $_numberOfDays jours',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),

                    // Bouton continuer
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      child: ElevatedButton(
                        onPressed: _selectedEndDate != null
                            ? () {
                                HapticFeedback.mediumImpact();
                                _showBookingConfirmation();
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF4A90E2),
                          disabledBackgroundColor: Colors.grey[300],
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Continuer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ).animate().slideY(begin: 0.2, end: 0, duration: 500.ms).fadeIn(),
        ],
      ),
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String label,
    bool strikeThrough = false,
  }) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: strikeThrough
              ? const Center(
                  child: Text(
                    '15',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.red,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                )
              : null,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF2E3E5C)),
        ),
      ],
    );
  }

  void _showBookingConfirmation() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BookingConfirmationSheet(
        propertyTitle: widget.propertyTitle,
        startDate: _selectedStartDate!,
        endDate: _selectedEndDate!,
        totalPrice: _totalPrice,
        numberOfDays: _numberOfDays,
      ),
    );
  }
}

// Widget de confirmation
class BookingConfirmationSheet extends StatelessWidget {
  final String propertyTitle;
  final DateTime startDate;
  final DateTime endDate;
  final String totalPrice;
  final int numberOfDays;

  const BookingConfirmationSheet({
    super.key,
    required this.propertyTitle,
    required this.startDate,
    required this.endDate,
    required this.totalPrice,
    required this.numberOfDays,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),

          // Success icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF00E676).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_rounded,
              size: 50,
              color: Color(0xFF00E676),
            ),
          ).animate().scale(duration: 500.ms, curve: Curves.bounceOut),

          const SizedBox(height: 20),
          const Text(
            'Réservation confirmée !',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E3E5C),
            ),
          ),
          const SizedBox(height: 30),

          // Détails
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _buildDetailRow('Propriété', propertyTitle),
                const Divider(),
                _buildDetailRow(
                  'Dates',
                  '${DateFormat('dd MMM').format(startDate)} - ${DateFormat('dd MMM').format(endDate)}',
                ),
                const Divider(),
                _buildDetailRow('Durée', '$numberOfDays jours'),
                const Divider(),
                _buildDetailRow('Total', '$totalPrice FCFA', isPrice: true),
              ],
            ),
          ),

          const SizedBox(height: 30),

          // Boutons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Retour'),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A90E2),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Voir mes réservations',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isPrice = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontWeight: isPrice ? FontWeight.bold : FontWeight.w500,
              color: isPrice
                  ? const Color(0xFF4A90E2)
                  : const Color(0xFF2E3E5C),
              fontSize: isPrice ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
