# Quick Start Guide

## Running the Application

### Step 1: Install Dependencies
Open a terminal in the project directory and run:
```bash
flutter pub get
```

### Step 2: Run the App
Connect a device/emulator and run:
```bash
flutter run
```

Or run on a specific device:
```bash
flutter run -d chrome          # For web
flutter run -d windows         # For Windows
flutter run -d <device-id>     # For mobile devices
```

## Testing the App

### As Admin:
1. On Welcome Screen, tap "Sign Up as Admin"
2. Fill in:
   - Email: admin@example.com
   - Password: admin123
   - Admin Code: ADMIN2024
3. Login as admin
4. You'll see the Admin Dashboard with existing trips
5. Click "Add New Trip" to create new trips
6. Use delete icon to remove trips

### As User:
1. On Welcome Screen, tap "Sign Up as User"
2. Fill in:
   - Email: user@example.com
   - Password: user123
3. Login as user
4. Browse available trips
5. Use search bar to filter trips
6. Tap on any trip card to view details
7. Click "Book Now" to book a trip
8. Fill in booking form (Name and Phone)
9. View your profile and bookings in Profile tab
10. Use chatbot button (bottom right) to ask questions

## App Navigation Flow

### Admin Flow:
```
Welcome → Admin Signup → Login → Admin Dashboard
                                      ↓
                                  Add Trip
```

### User Flow:
```
Welcome → User Signup → Login → User Home
                                   ↓
                    Trip Details → Booking Form
                                   ↓
                    Profile (View Bookings)
                                   ↓
                              Chatbot Support
```

## Features to Test

### Admin Features:
- ✅ Add new trips with title, date, description, and image URL
- ✅ View all trips with seat availability
- ✅ Delete trips

### User Features:
- ✅ Search trips by title
- ✅ View trip details with images
- ✅ Check seat availability (X/21)
- ✅ Book trips with personal information
- ✅ View booking history in profile
- ✅ Edit profile email
- ✅ Chat with bot assistant

## Mock Data

The app comes with 4 pre-loaded trips:
1. Beach Paradise Tour (Dec 15, 2024) - 15 seats available
2. Mountain Adventure (Dec 20, 2024) - 18 seats available
3. City Cultural Tour (Dec 25, 2024) - 12 seats available
4. Desert Safari (Jan 5, 2025) - 20 seats available

And 2 sample bookings in user profile.

## Chatbot Commands

Try asking the chatbot:
- "Hello" - Get a greeting
- "Tell me about trips" - Learn about available trips
- "How do I book?" - Get booking instructions
- "Help" - See all available commands
- "Thank you" - Get a polite response

## Troubleshooting

### If you get dependency errors:
```bash
flutter clean
flutter pub get
```

### If images don't load:
- Check your internet connection (images are from Unsplash)
- Or use local image URLs in the Add Trip screen

### If the app doesn't run:
```bash
flutter doctor
```
This will show you what needs to be set up.

## Project Structure Overview

```
lib/
├── main.dart                     # Entry point
├── models/                       # Data models
│   ├── trip.dart                # Trip model
│   ├── booking.dart             # Booking model
│   └── chat_message.dart        # Chat message model
├── data/
│   └── mock_data.dart           # Mock data storage
└── screens/                      # All UI screens
    ├── welcome_screen.dart      # Landing page
    ├── *_signup_screen.dart     # Signup screens
    ├── login_screen.dart        # Login screen
    ├── admin_home_screen.dart   # Admin dashboard
    ├── add_trip_screen.dart     # Add trip form
    ├── user_home_screen.dart    # User home with search
    ├── trip_details_screen.dart # Trip details view
    ├── booking_form_screen.dart # Booking form
    ├── user_profile_screen.dart # User profile & bookings
    └── chatbot_screen.dart      # Chat interface
```

## Tips

1. **Data Persistence**: All data is in-memory and resets when you restart the app
2. **Images**: You can use any image URL when adding trips
3. **Seats**: Each trip has 21 total seats by default
4. **Navigation**: Use device back button or app bar back button to navigate
5. **Logout**: Available in top-right corner of Admin Dashboard and User Profile

Happy testing! 🚀
