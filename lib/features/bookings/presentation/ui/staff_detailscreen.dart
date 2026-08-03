import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:salon_app/core/constant_colors.dart';
import 'package:salon_app/features/bookings/presentation/bloc/booking_bloc.dart';
import 'package:salon_app/features/home/presentation/ui/booking_confirmationscreen.dart';

class StaffDetailScreen extends StatefulWidget {
  final dynamic staff;
  final dynamic service;

  const StaffDetailScreen({
    super.key,
    required this.staff,
    required this.service,
  });

  @override
  State<StaffDetailScreen> createState() =>
      _StaffDetailScreenState();
}

class _StaffDetailScreenState extends State<StaffDetailScreen> {
  late String selectedDate;
  String? selectedSlot;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();

  /// ✅ REAL-TIME DATE (NOT HARDCODED)
  selectedDate = DateFormat('yyyy-MM-dd').format(today);
    context.read<BookingBloc>().add(
          LoadSlotsEvent(
            staffId: widget.staff.id,
            date: selectedDate,
            staffSlots: widget.staff.availableSlots,
          ),
        );
  }
@override
Widget build(BuildContext context) {
  final today = DateTime.now();
  final tomorrow = today.add(const Duration(days: 1));

  final formatter = DateFormat('yyyy-MM-dd');
  final displayFormat = DateFormat('EEE, MMM d'); // ✅ FIXED

  final todayStr = formatter.format(today);
  final tomorrowStr = formatter.format(tomorrow);

  return Scaffold(
    appBar: AppBar(
      title: Text('Slot Booking',style: TextStyle(fontWeight: FontWeight.bold),),
      centerTitle: true,
    ),

    bottomNavigationBar: Padding(
      padding: const EdgeInsets.all(16),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: AppColor.primary,
          foregroundColor: AppColor.secondary
        ),
        onPressed: selectedSlot == null
            ? null
            : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingConfirmScreen(
                      service: widget.service,
                      staff: widget.staff,
                      selectedTime: selectedSlot!,
                      selectedDate: selectedDate,
                    ),
                  ),
                );
              },
        child: const Text("Continue",),
      ),
    ),

    body: Column(
      children: [
        /// IMAGE
        Stack(
          children: [
            Container(
              width: double.infinity,
              height: 260,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.staff.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              height: 260,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.transparent
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
          ],
        ),

        /// CONTENT
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.staff.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),
                    
                  const Text(
                    "Select Date",
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 10),

                  /// ✅ FIXED ROW
                  Row(
                    children: [
                      _dateChip(displayFormat.format(today), todayStr),
                      const SizedBox(width: 8),
                      _dateChip(displayFormat.format(tomorrow), tomorrowStr),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Available Slots",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  BlocBuilder<BookingBloc, BookingState>(
                    builder: (context, state) {
                      if (state is BookingLoading) {
                        return const Center(
                            child: CircularProgressIndicator());
                      }

                      if (state is SlotsLoaded) {
                        final List<String> allSlots =
                            List<String>.from(widget.staff.availableSlots);

                        return Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: allSlots.map<Widget>((slot) {
                            final isBooked =
                                state.bookedSlots.contains(slot);

                            return ChoiceChip(
                              label: Text(slot),
                              selected: selectedSlot == slot,
                              selectedColor: Colors.black,
                              labelStyle: TextStyle(
                                color: selectedSlot == slot
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              onSelected: isBooked
                                  ? null
                                  : (_) {
                                      setState(() {
                                        selectedSlot = slot;
                                      });
                                    },
                              backgroundColor: Colors.grey.shade200,
                              disabledColor: Colors.grey.shade400,
                            );
                          }).toList(),
                        );
                      }

                      return const SizedBox();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _dateChip(String label, String dateValue) {
  final isSelected = selectedDate == dateValue;

  return ChoiceChip(
    label: Text(label),
    selected: isSelected,
    selectedColor: Colors.black,
    labelStyle: TextStyle(
      color: isSelected ? Colors.white : Colors.black,
    ),
    onSelected: (_) {
      setState(() {
        selectedDate = dateValue;
        selectedSlot = null;
      });

      /// 🔥 reload slots when date changes
      context.read<BookingBloc>().add(
            LoadSlotsEvent(
              staffId: widget.staff.id,
              date: selectedDate,
              staffSlots:
                  widget.staff.availableSlots,
            ),
          );
    },
  );
}
}