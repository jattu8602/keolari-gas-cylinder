# Keolari Gas Cylinder App

A Flutter mobile application for gas cylinder booking and delivery management.

## Features

- **Phone Authentication**: OTP-based login system
- **Profile Management**: User can set name and location
- **Gas Cylinder Booking**: Easy booking with pre-filled details
- **Location Services**: GPS location detection and map selection
- **Order Tracking**: View all bookings with status updates
- **Order History**: Track completed and cancelled orders
- **Session Management**: Secure storage of user data

## Setup Instructions

### 1. Firebase Configuration

1. Replace the placeholder values in `lib/firebase_options.dart` with your actual Firebase project configuration
2. Make sure your `google-services.json` file is properly placed in the `android/app/` directory

### 2. Dependencies

The app uses the following key dependencies:

- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication services
- `cloud_firestore`: Database operations
- `flutter_secure_storage`: Secure local storage
- `google_maps_flutter`: Map integration
- `location`: GPS location services

### 3. Running the App

```bash
# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Testing

For testing purposes, use:

- **Phone Number**: +918602074069
- **OTP**: 1234

## App Flow

1. **Splash Screen**: Checks authentication status
2. **Phone Auth**: Enter mobile number
3. **OTP Verification**: Enter 4-digit OTP
4. **Profile Setup**: Set name and location (for new users)
5. **Main Dashboard**: Book gas cylinders and manage orders
6. **Booking Form**: Pre-filled form with user details
7. **Order Management**: View current and historical orders
8. **Profile Settings**: Update user information

## Database Structure

### Users Collection

```json
{
  "phoneNumber": "string",
  "name": "string",
  "location": "string",
  "latitude": "number",
  "longitude": "number",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

### Bookings Collection

```json
{
  "phoneNumber": "string",
  "name": "string",
  "location": "string",
  "latitude": "number",
  "longitude": "number",
  "status": "pending|completed|rejected",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

## Admin Features

The admin can manage orders through Firebase Console by updating the `status` field in the bookings collection:

- `pending`: Order is waiting for processing
- `completed`: Order has been delivered
- `rejected`: Order has been cancelled

## Security Notes

- User data is stored securely using Flutter Secure Storage
- Phone numbers are verified through OTP
- Location data is encrypted and stored locally
- Firebase security rules should be configured for production use

## Next Steps

1. Configure Firebase Authentication for production
2. Set up Firebase Security Rules
3. Add push notifications for order updates
4. Implement admin dashboard (Next.js website)
5. Add payment integration
6. Implement order tracking with real-time updates
# keolari-gas-cylinder
