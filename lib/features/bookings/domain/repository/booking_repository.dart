import 'package:salon_app/features/bookings/domain/entity/booking_entity.dart';

abstract class BookingRepository {
  Future<void> createBooking(BookingEntity booking);
  Future<List<BookingEntity>> getUserBookings(String userId);
  Future<List<String>> getBookedSlots(String staffId, String date);
}