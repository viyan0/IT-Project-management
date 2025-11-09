# Supabase Database Setup

This document contains all the SQL commands needed to set up your Supabase database for the Trip Booking Application.

## Prerequisites

1. Create a Supabase project at https://supabase.com
2. Navigate to the SQL Editor in your Supabase dashboard

## Step 1: Create Tables

Run the following SQL commands in the Supabase SQL Editor:

### 1.1 Create user_profiles table

```sql
-- Create user_profiles table
CREATE TABLE user_profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  role TEXT NOT NULL CHECK (role IN ('admin', 'user')),
  name TEXT,
  phone TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;

-- Policy: Users can read their own profile
CREATE POLICY "Users can read own profile"
  ON user_profiles
  FOR SELECT
  USING (auth.uid() = id);

-- Policy: Users can update their own profile
CREATE POLICY "Users can update own profile"
  ON user_profiles
  FOR UPDATE
  USING (auth.uid() = id);

-- Policy: Allow insert during signup
CREATE POLICY "Allow insert during signup"
  ON user_profiles
  FOR INSERT
  WITH CHECK (true);
```

### 1.2 Create trips table

```sql
-- Create trips table
CREATE TABLE trips (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  date DATE NOT NULL,
  description TEXT NOT NULL,
  image_url TEXT NOT NULL,
  seats_available INTEGER NOT NULL DEFAULT 21,
  created_by UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE trips ENABLE ROW LEVEL SECURITY;

-- Policy: Anyone can read trips
CREATE POLICY "Anyone can read trips"
  ON trips
  FOR SELECT
  USING (true);

-- Policy: Only admins can insert trips
CREATE POLICY "Admins can insert trips"
  ON trips
  FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM user_profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Policy: Only admins can delete trips
CREATE POLICY "Admins can delete trips"
  ON trips
  FOR DELETE
  USING (
    EXISTS (
      SELECT 1 FROM user_profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );

-- Policy: Only admins can update trips
CREATE POLICY "Admins can update trips"
  ON trips
  FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM user_profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );
```

### 1.3 Create bookings table

```sql
-- Create bookings table
CREATE TABLE bookings (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  trip_id UUID REFERENCES trips(id) ON DELETE CASCADE NOT NULL,
  user_name TEXT NOT NULL,
  phone_number TEXT NOT NULL,
  seat_number INTEGER NOT NULL,
  booking_date TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(trip_id, seat_number)
);

-- Enable Row Level Security
ALTER TABLE bookings ENABLE ROW LEVEL SECURITY;

-- Policy: Users can read their own bookings
CREATE POLICY "Users can read own bookings"
  ON bookings
  FOR SELECT
  USING (auth.uid() = user_id);

-- Policy: Users can insert their own bookings
CREATE POLICY "Users can insert own bookings"
  ON bookings
  FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Policy: Admins can read all bookings
CREATE POLICY "Admins can read all bookings"
  ON bookings
  FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM user_profiles
      WHERE id = auth.uid() AND role = 'admin'
    )
  );
```

## Step 2: Create Storage Bucket

### Create the Bucket

1. Go to **Storage** in your Supabase dashboard (left sidebar)
2. Click **"New bucket"** button
3. Enter bucket name: `trip-images` (exactly as shown, no spaces)
4. **IMPORTANT**: Check the **"Public bucket"** checkbox ✅
5. Click **"Create bucket"**

### Set Storage Policies

**IMPORTANT**: You must add policies manually after creating the bucket.

#### Method 1: Using the UI (Simpler)

1. Click on the `trip-images` bucket
2. Go to **"Policies"** tab
3. Click **"New Policy"**
4. Choose **"Get started quickly"**
5. Enable these permissions:
   - ✅ SELECT (read)
   - ✅ INSERT (upload)
   - ✅ DELETE (remove)
6. For the policy target, select **"Authenticated users only"**
7. Click **"Review"** then **"Save policy"**

#### Method 2: Using SQL (More Control)

Go to **SQL Editor** and run these commands:

```sql
-- Policy: Anyone can view trip images (public bucket)
CREATE POLICY "Anyone can view trip images"
  ON storage.objects FOR SELECT
  USING (bucket_id = 'trip-images');

-- Policy: Authenticated users can upload trip images
CREATE POLICY "Authenticated users can upload trip images"
  ON storage.objects FOR INSERT
  WITH CHECK (
    bucket_id = 'trip-images' AND
    auth.role() = 'authenticated'
  );

-- Policy: Authenticated users can delete trip images
CREATE POLICY "Authenticated users can delete trip images"
  ON storage.objects FOR DELETE
  USING (
    bucket_id = 'trip-images' AND
    auth.role() = 'authenticated'
  );
```

**Note**: The simplified version allows any authenticated user to upload/delete. For admin-only control, you would need to query the user_profiles table in the policy.

## Step 3: Create Database Function for Seat Decrement

**IMPORTANT**: This function ensures seats are decremented atomically (prevents double decrement issues).

Go to **SQL Editor** and run this command:

```sql
-- Function to atomically decrement trip seats
CREATE OR REPLACE FUNCTION decrement_trip_seats(trip_id UUID)
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  UPDATE trips
  SET seats_available = seats_available - 1
  WHERE id = trip_id
    AND seats_available > 0;
  
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Trip not found or no seats available';
  END IF;
END;
$$;
```

This function:
- Decrements seats by exactly 1
- Only decrements if seats are available
- Prevents race conditions when multiple users book simultaneously

## Step 4: Create Indexes (Optional but Recommended)

```sql
-- Create indexes for better performance
CREATE INDEX idx_user_profiles_role ON user_profiles(role);
CREATE INDEX idx_trips_created_at ON trips(created_at);
CREATE INDEX idx_trips_date ON trips(date);
CREATE INDEX idx_bookings_user_id ON bookings(user_id);
CREATE INDEX idx_bookings_trip_id ON bookings(trip_id);
CREATE INDEX idx_bookings_booking_date ON bookings(booking_date);
```

## Step 5: Enable Realtime (Optional)

If you want real-time updates:

```sql
-- Enable realtime for trips table
ALTER PUBLICATION supabase_realtime ADD TABLE trips;

-- Enable realtime for bookings table
ALTER PUBLICATION supabase_realtime ADD TABLE bookings;
```

## Testing the Setup

### Create an Admin User

1. Sign up through the app with admin code: `TRIP2024`
2. Or manually in Supabase dashboard:
   - Go to Authentication > Users
   - Create a new user
   - Then run this SQL to make them admin:

```sql
INSERT INTO user_profiles (id, role, name, phone)
VALUES ('[USER_ID_HERE]', 'admin', 'Admin Name', '+1234567890');
```

### Create a Test Trip

After creating an admin user, you can add trips through the app or manually:

```sql
INSERT INTO trips (title, date, description, image_url, seats_available, created_by)
VALUES (
  'Beach Paradise Tour',
  '2024-12-15',
  'Enjoy a relaxing day at the beautiful beach with crystal clear waters.',
  'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
  21,
  '[ADMIN_USER_ID]'
);
```

## Verification Checklist

- [ ] `user_profiles` table created with RLS enabled
- [ ] `trips` table created with RLS enabled
- [ ] `bookings` table created with RLS enabled
- [ ] `trip-images` storage bucket created and set to public
- [ ] Storage policies applied
- [ ] `decrement_trip_seats()` database function created
- [ ] Indexes created
- [ ] Test admin user created
- [ ] Test trip created (optional)

## Notes

- **Admin Signup**: No admin code required - users can freely sign up as admin
- **Seats**: Default is 21 seats per trip
- **RLS**: Row Level Security is enabled on all tables for data protection
- **Storage**: Trip images are stored in the public `trip-images` bucket

## Troubleshooting

### Database Errors

**Error: "new row violates row-level security policy"**
- Make sure RLS policies are created correctly
- Check that the user has the correct role in user_profiles

**Error: "permission denied for table"**
- Verify that RLS is enabled on the table
- Check that appropriate policies exist

### Storage/Upload Errors

**Error: "unsupported operation" or "namespace error"**
- **Most common cause**: The storage bucket doesn't exist
- Go to Storage → Make sure `trip-images` bucket exists
- Ensure the bucket name is exactly `trip-images` (no typos)
- Verify the bucket is marked as **PUBLIC**
- Check that storage policies are in place

**Images not uploading:**
1. Ensure the storage bucket is set to **PUBLIC** ✅
2. Verify storage policies are in place (go to bucket → Policies tab)
3. Make sure you're logged in as an authenticated user
4. Check the Flutter console/logs for detailed error messages
5. Verify your internet connection is stable

**Error: "Object not found" or "Bucket not found"**
- Double-check the bucket name is exactly `trip-images`
- Make sure you selected the correct Supabase project
- Verify you're using the correct Supabase URL and anon key

**Upload succeeds but image doesn't display:**
- Make sure the bucket is **PUBLIC**
- Check if the public URL is correctly generated
- Verify the image file is not corrupted

## Support

For issues with the database setup, check:
1. Supabase dashboard logs
2. SQL Editor for syntax errors
3. Table permissions and RLS policies
