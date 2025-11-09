class Booking {
  final String id;
  final String? userId;
  final String? tripId;
  final String tripName;
  final DateTime tripDate;
  final String fullName;
  final String phoneNumber;
  final int seatNumber;
  final DateTime bookingDate;

  Booking({
    required this.id,
    this.userId,
    this.tripId,
    required this.tripName,
    required this.tripDate,
    required this.fullName,
    required this.phoneNumber,
    this.seatNumber = 1,
    required this.bookingDate,
  });

  // From JSON (handles data from Supabase with trip join)
  factory Booking.fromJson(Map<String, dynamic> json) {
    // Handle trip data from join
    final tripData = json['trips'] as Map<String, dynamic>?;
    
    return Booking(
      id: json['id'].toString(),
      userId: json['user_id'] as String?,
      tripId: json['trip_id'] as String?,
      tripName: tripData != null 
          ? tripData['title'] as String
          : 'Unknown Trip',
      tripDate: tripData != null 
          ? DateTime.parse(tripData['date'] as String)
          : DateTime.now(),
      fullName: json['user_name'] as String,
      phoneNumber: json['phone_number'] as String,
      seatNumber: json['seat_number'] as int? ?? 1,
      bookingDate: DateTime.parse(json['booking_date'] as String),
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'trip_id': tripId,
      'user_name': fullName,
      'phone_number': phoneNumber,
      'seat_number': seatNumber,
      'booking_date': bookingDate.toIso8601String(),
    };
  }
}
