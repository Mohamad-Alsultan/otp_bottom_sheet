# OTP Bottom Sheet Package

A Flutter package that provides a customizable OTP (One-Time Password) bottom sheet widget with built-in API integration, country code picker, and phone number input.

## Features

- 🎨 Fully customizable colors (background, primary, text, borders, buttons)
- 📱 Responsive bottom sheet design
- ⌨️ Auto-focus and navigation between OTP fields
- 📋 Paste support for OTP codes
- ✅ Auto-verification when OTP is complete
- 🎯 Configurable OTP length (default: 6 digits)
- 🌐 RTL support ready
- 🔄 **API Integration** - Send and resend OTP via API calls
- ⏱️ **Resend Cooldown** - Built-in timer for resend functionality
- 🔔 **Error Handling** - Display error messages from API calls
- ⏳ **Loading States** - Visual feedback during API requests
- 🌍 **Country Code Picker** - Built-in country flag selector with phone number input
- 📞 **Auto-Send** - Automatically send OTP when phone number is entered

## Getting started

### Installation

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  test_package_app:
    git:
      url: https://github.com/your-username/test_package_app.git
      ref: main
```

Or if published to pub.dev:

```yaml
dependencies:
  test_package_app: ^0.0.1
```

### Run Example

To see the package in action, navigate to the example directory:

```bash
cd example
flutter pub get
flutter run
```

## Usage

### Basic Usage

```dart
import 'package:test_package_app/test_package_app.dart';

// Show OTP bottom sheet
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  subtitle: 'Please enter the 6-digit code sent to your phone',
  onCompleted: (otp) {
    print('OTP entered: $otp');
    // Handle OTP verification
  },
);
```

### With Custom Colors

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Verify Your Account',
  subtitle: 'Enter the verification code',
  backgroundColor: Colors.white,
  primaryColor: Colors.blue,
  textColor: Colors.black87,
  borderColor: Colors.grey.shade300,
  filledBorderColor: Colors.blue,
  buttonBackgroundColor: Colors.blue,
  buttonTextColor: Colors.white,
  onCompleted: (otp) {
    // Verify OTP
    verifyOtp(otp);
  },
);
```

### Custom OTP Length

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter 4-digit PIN',
  otpLength: 4,
  onCompleted: (pin) {
    print('PIN: $pin');
  },
);
```

### Without Verify Button (Auto-submit)

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  showVerifyButton: false,
  onCompleted: (otp) {
    // Automatically called when all digits are entered
    verifyOtp(otp);
  },
);
```

### Custom Styling

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  subtitle: 'Code sent to +1234567890',
  titleStyle: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.blue,
  ),
  subtitleStyle: TextStyle(
    fontSize: 14,
    color: Colors.grey,
  ),
  verifyButtonText: 'Confirm',
  onCompleted: (otp) {
    // Handle OTP
  },
);
```

### Get OTP Value from Bottom Sheet

```dart
final otp = await OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
);

if (otp != null) {
  print('User entered: $otp');
} else {
  print('User dismissed the bottom sheet');
}
```

### With Built-in API Integration (msgly.online)

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  subtitle: 'We will send a verification code',
  apiBaseUrl: 'https://msgly.online',
  apiKey: '3b4a5da36c3114436be873d3677b39e0caa05eba8acb718c195cae070b4f6649',
  showPhoneInput: true, // Show country picker and phone input
  autoSendOtp: true, // Automatically send OTP when phone number is entered
  onCompleted: (otp) {
    // Verify the entered OTP
    verifyOtp(otp);
  },
);
```

### With Custom API Functions

```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

// Example: Send OTP via API
Future<bool> sendOtpApi() async {
  try {
    final response = await http.post(
      Uri.parse('https://your-api.com/send-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phone': '+1234567890',
        // Add other required fields
      }),
    );
    
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['success'] == true;
    }
    return false;
  } catch (e) {
    print('Error sending OTP: $e');
    return false;
  }
}

// Example: Resend OTP via API
Future<bool> resendOtpApi() async {
  try {
    final response = await http.post(
      Uri.parse('https://your-api.com/resend-otp'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phone': '+1234567890',
      }),
    );
    
    return response.statusCode == 200;
  } catch (e) {
    return false;
  }
}

// Use in bottom sheet
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  subtitle: 'We sent a code to +1234567890',
  showPhoneInput: false, // Hide phone input if already have number
  onSendOtp: sendOtpApi,      // Called automatically when sheet opens
  onResendOtp: resendOtpApi,  // Called when user clicks resend
  onCompleted: (otp) {
    // Verify the entered OTP
    verifyOtp(otp);
  },
);
```

### Custom Resend Cooldown

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  onSendOtp: sendOtpApi,
  onResendOtp: resendOtpApi,
  resendCooldownSeconds: 120, // 2 minutes cooldown
  resendButtonText: 'إعادة الإرسال', // Arabic text
  onCompleted: (otp) {
    verifyOtp(otp);
  },
);
```

### Disable Auto-Send

```dart
OtpBottomSheet.show(
  context: context,
  title: 'Enter OTP',
  autoSendOtp: false, // Don't send automatically
  onSendOtp: sendOtpApi,
  onResendOtp: resendOtpApi,
  // User can manually trigger send via resend button
);
```

## Parameters

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `title` | `String?` | `null` | Title displayed at the top |
| `subtitle` | `String?` | `null` | Subtitle or description text |
| `otpLength` | `int` | `6` | Number of OTP digits |
| `onCompleted` | `Function(String)?` | `null` | Callback when OTP is complete |
| `backgroundColor` | `Color?` | Theme default | Bottom sheet background color |
| `primaryColor` | `Color?` | Theme primary | Primary color for active fields |
| `textColor` | `Color?` | Theme default | Text color |
| `borderColor` | `Color?` | Grey | Border color for empty fields |
| `filledBorderColor` | `Color?` | Primary color | Border color for filled fields |
| `buttonBackgroundColor` | `Color?` | Primary color | Verify button background |
| `buttonTextColor` | `Color?` | White | Verify button text color |
| `titleStyle` | `TextStyle?` | `null` | Custom title text style |
| `subtitleStyle` | `TextStyle?` | `null` | Custom subtitle text style |
| `showVerifyButton` | `bool` | `true` | Whether to show verify button |
| `verifyButtonText` | `String` | `'Verify'` | Verify button text |
| `autoFocus` | `bool` | `true` | Auto-focus first field |
| `onSendOtp` | `Future<bool> Function()?` | `null` | Function to send OTP via API |
| `onResendOtp` | `Future<bool> Function()?` | `null` | Function to resend OTP via API |
| `showResendButton` | `bool` | `true` | Whether to show resend button |
| `resendButtonText` | `String` | `'Resend Code'` | Resend button text |
| `resendButtonTextColor` | `Color?` | Primary color | Resend button text color |
| `resendCooldownSeconds` | `int` | `60` | Cooldown time before resend is allowed |
| `autoSendOtp` | `bool` | `true` | Auto-send OTP when phone number is entered |
| `apiBaseUrl` | `String?` | `null` | Base URL for API (e.g., 'https://msgly.online') |
| `apiKey` | `String?` | `null` | API key for authentication |
| `showPhoneInput` | `bool` | `true` | Show country picker and phone number input |
| `initialCountryCode` | `String?` | `null` | Initial country code (e.g., 'US', 'SA') |
| `initialPhoneNumber` | `String?` | `null` | Initial phone number value |
| `verificationCodeId` | `String?` | `null` | Verification code ID for resend (from send API response) |

## API Integration Details

The package supports two ways to integrate with APIs:

### 1. Built-in API Integration (msgly.online)

When you provide `apiBaseUrl` and `apiKey`, the package automatically handles API calls:

- **Send OTP**: `POST /api/v1/verification/send` with `phoneNumber` in body
- **Resend OTP**: `POST /api/v1/verification/resend` with `verificationCodeId` in body
- The package automatically stores `verificationCodeId` from the send response for resend functionality

### 2. Custom API Functions

You can provide custom functions for `onSendOtp` and `onResendOtp`:

- **`onSendOtp`**: Called automatically when phone number is entered (if `autoSendOtp` is `true`). Should return `true` if the API call succeeds, `false` otherwise.
- **`onResendOtp`**: Called when the user clicks the resend button. Should return `true` if the API call succeeds, `false` otherwise.

### Features

- **Error Handling**: If an API call fails or throws an exception, an error message will be displayed to the user.
- **Loading States**: The UI shows loading indicators during API calls.
- **Resend Cooldown**: After sending/resending, a cooldown timer prevents spam requests.
- **Auto-Send**: When `showPhoneInput` is `true` and `autoSendOtp` is `true`, OTP is automatically sent when user enters a valid phone number (7+ digits).

### Example: msgly.online API

```dart
OtpBottomSheet.show(
  context: context,
  apiBaseUrl: 'https://msgly.online',
  apiKey: 'your-api-key-here',
  showPhoneInput: true,
  autoSendOtp: true,
  onCompleted: (otp) {
    // Handle OTP verification
  },
);
```

The package will automatically:
1. Show country picker and phone input
2. When user enters phone number, call `/api/v1/verification/send`
3. Store `verificationCodeId` from response
4. Show OTP input fields
5. When user clicks resend, call `/api/v1/verification/resend` with stored `verificationCodeId`

## Example

Check out the [example](example/) directory for a complete working example demonstrating all features of the package.

To run the example:

```bash
cd example
flutter pub get
flutter run
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Additional information

This package provides a ready-to-use OTP input bottom sheet that can be easily customized to match your app's design. The component handles all the complexity of OTP input including auto-focus, navigation, paste support, validation, and API integration for sending/resending OTP codes.
