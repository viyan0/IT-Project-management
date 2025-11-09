import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/booking.dart';

class BookingService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Create a booking
  Future<Booking> createBooking({
    required String tripId,
    required String userName,
    required String phoneNumber,
    required int seatNumber,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('No user logged in');

    final response = await _supabase.from('bookings').insert({
      'user_id': user.id,
      'trip_id': tripId,
      'user_name': userName,
      'phone_number': phoneNumber,
      'seat_number': seatNumber,
    }).select().single();

    return Booking.fromJson(response);
  }

  // Get user's bookings with trip details
  Future<List<Booking>> getUserBookings() async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception('No user logged in');

    final response = await _supabase
        .from('bookings')
        .select('*, trips(*)')
        .eq('user_id', user.id)
        .order('booking_date', ascending: false);

    return (response as List).map((booking) => Booking.fromJson(booking)).toList();
  }

  // Get all bookings for a specific trip (admin only)
  Future<List<Booking>> getTripBookings(String tripId) async {
    final response = await _supabase
        .from('bookings')
        .select('*, trips(*)')
        .eq('trip_id', tripId)
        .order('booking_date', ascending: false);

    return (response as List).map((booking) => Booking.fromJson(booking)).toList();
  }

  // Cancel booking
  Future<void> cancelBooking(String bookingId) async {
    await _supabase.from('bookings').delete().eq('id', bookingId);
  }

  // Get next available seat number for a trip
  Future<int> getNextAvailableSeat(String tripId) async {
    final response = await _supabase
        .from('bookings')
        .select('seat_number')
        .eq('trip_id', tripId)
        .order('seat_number', ascending: false)
        .limit(1);

    if (response.isEmpty) {
      return 1; // First seat
    }

    return (response[0]['seat_number'] as int) + 1;
  }

  // Check if user has already booked this trip
  Future<bool> hasUserBookedTrip(String tripId) async {
    final user = _supabase.auth.currentUser;
    if (user == null) return false;

    final response = await _supabase
        .from('bookings')
        .select('id')
        .eq('user_id', user.id)
        .eq('trip_id', tripId)
        .limit(1);

    return response.isNotEmpty;
  }
}
