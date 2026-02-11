# OTP Bottom Sheet Example

This example demonstrates how to use the `test_package_app` package to display an OTP (One-Time Password) bottom sheet.

## Running the Example

1. Make sure you have Flutter installed
2. Navigate to the example directory:
   ```bash
   cd example
   ```

3. Get dependencies:
   ```bash
   flutter pub get
   ```

4. Run the app:
   ```bash
   flutter run
   ```

## Examples Included

### 1. With Built-in API Integration
Shows how to use the OTP bottom sheet with the built-in msgly.online API integration. Includes:
- Country code picker
- Phone number input
- Automatic OTP sending when phone number is entered
- OTP input fields
- Resend functionality

### 2. Without Phone Input
Shows a simple OTP input without phone number fields. Useful when you already have the phone number.

### 3. Custom Colors
Demonstrates how to customize the colors of the OTP bottom sheet to match your app's design.

## Features Demonstrated

- ✅ Country code picker with flags
- ✅ Phone number input
- ✅ Automatic API calls
- ✅ OTP input fields
- ✅ Resend functionality with cooldown
- ✅ Error handling
- ✅ Loading states
- ✅ Custom styling
