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
                'OTP Verification Demo',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Choose how to open OTP verification',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),

              // Page Examples Section
              const Text(
                'Full Page Examples:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 16),

              // Example 1: Full Page with Logo
              ElevatedButton.icon(
                onPressed: () => _navigateToOtpPageWithLogo(),
                icon: const Icon(Icons.pages),
                label: const Text('Open OTP Page (with Logo)'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Example 2: Full Page Custom Design
              ElevatedButton.icon(
                onPressed: () => _navigateToOtpPageCustom(),
                icon: const Icon(Icons.design_services),
                label: const Text('Open OTP Page (Custom Design)'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Bottom Sheet Examples Section
              const Text(
                'Bottom Sheet Examples:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              const SizedBox(height: 16),

              // Example 3: Bottom Sheet with API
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

              const SizedBox(height: 12),

              // Example 4: Bottom Sheet without Phone
              ElevatedButton.icon(
                onPressed: () => _showOtpSheetWithoutPhone(),
                icon: const Icon(Icons.numbers),
                label: const Text('Open OTP Sheet (no phone)'),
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

  // Example 1: Navigate to Full Page with Logo
  void _navigateToOtpPageWithLogo() {
    OtpPage.navigate(
      context: context,
      title: 'Verify Your Account',
      subtitle: 'Enter the verification code sent to your phone',
      logo: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.verified_user, size: 60, color: Colors.blue),
      ),
      logoHeight: 100,
      logoWidth: 100,
      apiBaseUrl: 'https://msgly.online',
      apiKey:
          '3b4a5da36c3114436be873d3677b39e0caa05eba8acb718c195cae070b4f6649',
      showPhoneInput: true,
      autoSendOtp: true,
      primaryColor: Colors.blue,
      appBarColor: Colors.blue,
      appBarTextColor: Colors.white,
      fontFamily: 'Roboto',
      onCompleted: (otp) {
        setState(() {
          _lastOtp = otp;
        });
        _showSuccessDialog('OTP entered: $otp');
      },
    );
  }

  // Example 2: Navigate to Full Page with Custom Design
  void _navigateToOtpPageCustom() {
    OtpPage.navigate(
      context: context,
      title: 'أدخل رمز التحقق',
      subtitle: 'سيتم إرسال رمز التحقق إلى رقم هاتفك',
      logo: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.purple.shade400, Colors.purple.shade600],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.lock_outline, size: 50, color: Colors.white),
      ),
      logoHeight: 120,
      logoWidth: 120,
      apiBaseUrl: 'https://msgly.online',
      apiKey:
          '3b4a5da36c3114436be873d3677b39e0caa05eba8acb718c195cae070b4f6649',
      showPhoneInput: true,
      autoSendOtp: true,
      backgroundColor: Colors.grey.shade50,
      primaryColor: Colors.purple,
      textColor: Colors.black87,
      borderColor: Colors.grey.shade300,
      filledBorderColor: Colors.purple,
      buttonBackgroundColor: Colors.purple,
      buttonTextColor: Colors.white,
      resendButtonTextColor: Colors.purple,
      appBarColor: Colors.purple,
      appBarTextColor: Colors.white,
      appBarTitle: 'التحقق من الهوية',
      fontFamily: 'Cairo', // Arabic font example
      titleStyle: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Colors.purple,
      ),
      subtitleStyle: TextStyle(fontSize: 16, color: Colors.grey.shade700),
      onCompleted: (otp) {
        setState(() {
          _lastOtp = otp;
        });
        _showSuccessDialog('OTP entered: $otp');
      },
    );
  }

  // Example 3: Bottom Sheet with Built-in API Integration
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

  // Example 4: Bottom Sheet without Phone Input (OTP fields only)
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
