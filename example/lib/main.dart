import 'package:flutter/material.dart';
import 'package:test_package_app/test_package_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OTP Bottom Sheet Example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _lastOtp;
  String? _lastPhoneNumber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Bottom Sheet Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user, size: 80, color: Colors.blue),
              const SizedBox(height: 32),
              const Text(
                'OTP Bottom Sheet Demo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Click the button below to open the OTP bottom sheet',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 48),

              // Example 1: With Built-in API (msgly.online)
              ElevatedButton.icon(
                onPressed: () => _showOtpSheetWithApi(),
                icon: const Icon(Icons.send),
                label: const Text('Open OTP Sheet (with API)'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Example 2: Without Phone Input
              ElevatedButton.icon(
                onPressed: () => _showOtpSheetWithoutPhone(),
                icon: const Icon(Icons.numbers),
                label: const Text('Open OTP Sheet (no phone input)'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Example 3: Custom Colors
              ElevatedButton.icon(
                onPressed: () => _showOtpSheetCustomColors(),
                icon: const Icon(Icons.palette),
                label: const Text('Open OTP Sheet (custom colors)'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),

              if (_lastOtp != null) ...[
                const SizedBox(height: 48),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Last Entered OTP:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _lastOtp!,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                          letterSpacing: 4,
                        ),
                      ),
                      if (_lastPhoneNumber != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Phone: $_lastPhoneNumber',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Example 1: With Built-in API Integration
  void _showOtpSheetWithApi() {
    OtpBottomSheet.show(
      context: context,
      title: 'Enter Verification Code',
      subtitle: 'We will send a verification code to your phone number',
      apiBaseUrl: 'https://msgly.online',
      apiKey:
          '3b4a5da36c3114436be873d3677b39e0caa05eba8acb718c195cae070b4f6649',
      showPhoneInput: true,
      autoSendOtp: true,
      onCompleted: (otp) {
        setState(() {
          _lastOtp = otp;
          _lastPhoneNumber = null; // Will be set from phone input
        });
        Navigator.of(context).pop();
        _showSuccessDialog('OTP entered: $otp');
      },
    );
  }

  // Example 2: Without Phone Input (OTP fields only)
  void _showOtpSheetWithoutPhone() {
    OtpBottomSheet.show(
      context: context,
      title: 'Enter OTP Code',
      subtitle: 'Please enter the 6-digit code sent to your phone',
      showPhoneInput: false,
      otpLength: 6,
      onCompleted: (otp) {
        setState(() {
          _lastOtp = otp;
        });
        Navigator.of(context).pop();
        _showSuccessDialog('OTP entered: $otp');
      },
    );
  }

  // Example 3: Custom Colors
  void _showOtpSheetCustomColors() {
    OtpBottomSheet.show(
      context: context,
      title: 'Verify Your Account',
      subtitle: 'Enter the verification code',
      backgroundColor: Colors.white,
      primaryColor: Colors.purple,
      textColor: Colors.black87,
      borderColor: Colors.grey.shade300,
      filledBorderColor: Colors.purple,
      buttonBackgroundColor: Colors.purple,
      buttonTextColor: Colors.white,
      resendButtonTextColor: Colors.purple,
      showPhoneInput: true,
      apiBaseUrl: 'https://msgly.online',
      apiKey:
          '3b4a5da36c3114436be873d3677b39e0caa05eba8acb718c195cae070b4f6649',
      autoSendOtp: true,
      onCompleted: (otp) {
        setState(() {
          _lastOtp = otp;
        });
        Navigator.of(context).pop();
        _showSuccessDialog('OTP entered: $otp');
      },
    );
  }

  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Success'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
