part of 'booking_bloc.dart';

abstract class BookingEvent {}

class CreateBookingEvent extends BookingEvent {
  final BookingEntity booking;

  CreateBookingEvent(this.booking);
}

class GetUserBookingsEvent extends BookingEvent {
  final String userId;

  GetUserBookingsEvent(this.userId);
}

class LoadSlotsEvent extends BookingEvent {
  final String staffId;
  final String date;
  final List<String> staffSlots;

  LoadSlotsEvent({
    required this.staffId,
    required this.date,
    required this.staffSlots,
  });
}
