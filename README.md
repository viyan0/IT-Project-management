# Trip Booking Application

A Flutter mobile application for booking trips with separate admin and user interfaces.

## Features

### Admin Features
- **Admin Signup/Login**: Simple email/password authentication
- **Trip Management**: Add new trips with details (title, date, description, images)
- **Trip Deletion**: Remove trips from the system
- **Dashboard**: View all trips with booking statistics

### User Features
- **User Signup/Login**: Simple email/password authentication
- **Browse Trips**: View all available trips with search functionality
- **Trip Details**: See detailed information about each trip including:
  - Trip images
  - Description
  - Date
  - Available seats (X/21)
  - Bus interior preview
- **Book Trips**: Fill out booking form with name and phone number
- **Profile Management**: Edit user profile information
- **Booking History**: View all past bookings
- **Chatbot**: Interactive assistant to help with trip-related queries

## Screens

1. **Welcome Screen** - Entry point with signup options
2. **Admin Signup Screen** - Admin registration with admin code
3. **User Signup Screen** - User registration
4. **Login Screen** - Unified login for admin and users
5. **Admin Home Screen** - Trip management dashboard
6. **Add Trip Screen** - Form to create new trips
7. **User Home Screen** - Browse and search trips
8. **Trip Details Screen** - Detailed trip information
9. **Booking Form Screen** - Complete trip booking
10. **User Profile Screen** - Manage profile and view bookings
11. **Chatbot Screen** - Interactive travel assistant

## Getting Started

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK
- Android Studio / VS Code
- An Android emulator or iOS simulator

### Installation

1. Clone the repository or navigate to the project directory

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. **Set up Supabase Database:**
   - Follow the instructions in `SUPABASE_SETUP.md`
   - Create tables: `user_profiles`, `trips`, `bookings`
   - Set up storage bucket: `trip-images`
   - Configure Row Level Security policies

4. **Configure Supabase credentials** (already configured in `lib/services/supabase_config.dart`):
   - URL: `https://xlhvnzyncsnefrdsrirm.supabase.co`
   - Anon Key: Already set in the config file

5. Run the app:
   ```bash
   flutter run
   ```

## Backend Integration

The application is connected to Supabase for real-time data management:
- **Authentication**: Email/password authentication with role-based access
- **Database**: PostgreSQL with Row Level Security
- **Storage**: Trip images stored in Supabase Storage
- **Admin Signup**: Anyone can sign up as admin (no code required)

## Project Structure

```
lib/
├── main.dart                 # App entry point with Supabase initialization
├── models/                   # Data models with JSON serialization
│   ├── trip.dart
│   ├── booking.dart
│   └── chat_message.dart
├── services/                 # Backend services
│   ├── supabase_config.dart  # Supabase configuration
│   ├── auth_service.dart     # Authentication service
│   ├── trip_service.dart     # Trip management service
│   └── booking_service.dart  # Booking management service
├── data/                     # Mock data (legacy, not used)
│   └── mock_data.dart
└── screens/                  # UI screens
    ├── welcome_screen.dart
    ├── admin_signup_screen.dart
    ├── user_signup_screen.dart
    ├── login_screen.dart
    ├── admin_home_screen.dart
    ├── add_trip_screen.dart
    ├── user_home_screen.dart
    ├── trip_details_screen.dart
    ├── booking_form_screen.dart
    ├── user_profile_screen.dart
    └── chatbot_screen.dart
```

## Technologies Used

- **Flutter** - UI framework
- **Material Design 3** - Design system
- **Supabase** - Backend as a Service (Authentication, Database, Storage)
- **PostgreSQL** - Database (via Supabase)
- **intl** - Date formatting
- **image_picker** - Image selection from gallery

## Notes

- **Admin Signup**: No admin code required - simply choose "Admin" signup option
- **Authentication**: Real email/password authentication via Supabase
- **Data Persistence**: All data is stored in Supabase PostgreSQL database
- **Image Upload**: Trip images are uploaded to Supabase Storage
- **Security**: Row Level Security (RLS) ensures data protection
- **Roles**: Users are automatically assigned 'user' or 'admin' role during signup

## Features Implemented

✅ Supabase backend integration  
✅ Real authentication system with email/password  
✅ Role-based access control (Admin/User)  
✅ Image upload to cloud storage  
✅ Real-time data synchronization  
✅ Persistent data storage  
✅ User profile management  
✅ Booking management with seat assignment  

## Future Enhancements

- Payment gateway integration
- Push notifications for trip updates
- Real-time chat support with AI
- Google Maps integration for trip locations
- Rating and review system
- Photo gallery for trips
- Trip cancellation and refund system
- Email notifications for bookings

## License

This project is created for educational purposes.
