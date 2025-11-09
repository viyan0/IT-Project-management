import '../models/trip.dart';
import '../models/booking.dart';

class MockData {
  static List<Trip> trips = [
    Trip(
      id: '1',
      title: 'Beach Paradise Tour',
      date: DateTime(2024, 12, 15),
      description: 'Enjoy a relaxing day at the beautiful beach with crystal clear waters. Includes lunch and beach activities.',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
      availableSeats: 15,
    ),
    Trip(
      id: '2',
      title: 'Mountain Adventure',
      date: DateTime(2024, 12, 20),
      description: 'Experience breathtaking mountain views and hiking trails. Perfect for nature lovers.',
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
      availableSeats: 18,
    ),
    Trip(
      id: '3',
      title: 'City Cultural Tour',
      date: DateTime(2024, 12, 25),
      description: 'Explore historic landmarks and museums. Learn about local culture and traditions.',
      imageUrl: 'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=800',
      availableSeats: 12,
    ),
    Trip(
      id: '4',
      title: 'Desert Safari',
      date: DateTime(2025, 1, 5),
      description: 'An exciting desert adventure with dune bashing, camel rides, and traditional dinner.',
      imageUrl: 'https://images.unsplash.com/photo-1509316785289-025f5b846b35?w=800',
      availableSeats: 20,
    ),
  ];

  static List<Booking> userBookings = [
    Booking(
      id: '1',
      tripName: 'Beach Paradise Tour',
      tripDate: DateTime(2024, 11, 10),
      fullName: 'John Doe',
      phoneNumber: '+1234567890',
      bookingDate: DateTime(2024, 11, 1),
    ),
    Booking(
      id: '2',
      tripName: 'Mountain Adventure',
      tripDate: DateTime(2024, 10, 15),
      fullName: 'John Doe',
      phoneNumber: '+1234567890',
      bookingDate: DateTime(2024, 10, 5),
    ),
  ];

  static String currentUserEmail = 'user@example.com';

  static void addTrip(Trip trip) {
    trips.add(trip);
  }

  static void deleteTrip(String id) {
    trips.removeWhere((trip) => trip.id == id);
  }

  static void addBooking(Booking booking) {
    userBookings.add(booking);
  }

  static void decrementSeats(String tripId) {
    final tripIndex = trips.indexWhere((trip) => trip.id == tripId);
    if (tripIndex != -1 && trips[tripIndex].availableSeats > 0) {
      trips[tripIndex] = Trip(
        id: trips[tripIndex].id,
        title: trips[tripIndex].title,
        date: trips[tripIndex].date,
        description: trips[tripIndex].description,
        imageUrl: trips[tripIndex].imageUrl,
        availableSeats: trips[tripIndex].availableSeats - 1,
        totalSeats: trips[tripIndex].totalSeats,
      );
    }
  }
}
