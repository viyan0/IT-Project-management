import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/trip.dart';

class TripService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Get all trips
  Future<List<Trip>> getAllTrips() async {
    final response = await _supabase
        .from('trips')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((trip) => Trip.fromJson(trip)).toList();
  }

  // Search trips by title
  Future<List<Trip>> searchTrips(String query) async {
    final response = await _supabase
        .from('trips')
        .select()
        .ilike('title', '%$query%')
        .order('created_at', ascending: false);

    return (response as List).map((trip) => Trip.fromJson(trip)).toList();
  }

  // Get trip by ID
  Future<Trip?> getTripById(String id) async {
    final response = await _supabase
        .from('trips')
        .select()
        .eq('id', id)
        .single();

    return Trip.fromJson(response);
  }

  // Add new trip with image upload
  Future<Trip> addTrip({
    required String title,
    required DateTime date,
    required String description,
    required Uint8List imageBytes,
    required String fileName,
    int seatsAvailable = 21,
  }) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception('No user logged in');

      // Upload image to storage
      final imageExtension = fileName.split('.').last.toLowerCase();
      final imagePath = '${DateTime.now().millisecondsSinceEpoch}.$imageExtension';
      
      print('Uploading image to path: $imagePath');
      print('Image bytes size: ${imageBytes.length}');
      
      // Determine content type based on extension
      String contentType;
      switch (imageExtension) {
        case 'jpg':
        case 'jpeg':
          contentType = 'image/jpeg';
          break;
        case 'png':
          contentType = 'image/png';
          break;
        case 'gif':
          contentType = 'image/gif';
          break;
        case 'webp':
          contentType = 'image/webp';
          break;
        default:
          contentType = 'image/jpeg';
      }
      
      print('Content type: $contentType');
      print('Bytes to upload: ${imageBytes.length}');
      
      await _supabase.storage
          .from('trip-images')
          .uploadBinary(
            imagePath,
            imageBytes,
            fileOptions: FileOptions(
              contentType: contentType,
              upsert: false,
            ),
          );

      print('Image uploaded successfully');

      // Get public URL
      final imageUrl = _supabase.storage
          .from('trip-images')
          .getPublicUrl(imagePath);

      print('Public URL: $imageUrl');

      // Insert trip data
      final response = await _supabase.from('trips').insert({
        'title': title,
        'date': date.toIso8601String(),
        'description': description,
        'image_url': imageUrl,
        'seats_available': seatsAvailable,
        'created_by': user.id,
      }).select().single();

      print('Trip created successfully');

      return Trip.fromJson(response);
    } catch (e) {
      print('Error in addTrip: $e');
      print('Error type: ${e.runtimeType}');
      rethrow;
    }
  }

  // Delete trip
  Future<void> deleteTrip(String tripId, String imageUrl) async {
    // Delete image from storage
    try {
      final imagePath = imageUrl.split('/').last.split('?').first;
      await _supabase.storage
          .from('trip-images')
          .remove([imagePath]);
    } catch (e) {
      // Continue even if image deletion fails
      print('Error deleting image: $e');
    }

    // Delete trip from database
    await _supabase.from('trips').delete().eq('id', tripId);
  }

  // Update trip seats (called when booking is made)
  Future<void> decrementSeats(String tripId) async {
    print('🔧 decrementSeats called for trip: $tripId');
    // Use database function for atomic seat decrement
    await _supabase.rpc('decrement_trip_seats', params: {'trip_id': tripId});
    print('🔧 decrementSeats completed');
  }
}
