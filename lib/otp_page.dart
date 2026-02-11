import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:country_code_picker/country_code_picker.dart';

/// A full-screen customizable OTP page widget with API support
class OtpPage extends StatefulWidget {
  /// Title displayed at the top of the page
  final String? title;

  /// Subtitle or description text
  final String? subtitle;

  /// Number of OTP digits (default: 6)
  final int otpLength;

  /// Callback function called when OTP is completed
  final Function(String otp)? onCompleted;

  /// Function to send OTP via API. Should return true if successful, false otherwise.
  final Future<bool> Function()? onSendOtp;

  /// Function to resend OTP via API. Should return true if successful, false otherwise.
  final Future<bool> Function()? onResendOtp;

  /// Background color of the page
  final Color? backgroundColor;

  /// Primary color for active OTP fields and buttons
  final Color? primaryColor;

  /// Text color
  final Color? textColor;

  /// Border color for OTP input fields
  final Color? borderColor;

  /// Filled border color when field has value
  final Color? filledBorderColor;

  /// Button text color
  final Color? buttonTextColor;

  /// Button background color
  final Color? buttonBackgroundColor;

  /// Resend button text color
  final Color? resendButtonTextColor;

  /// Title text style
  final TextStyle? titleStyle;

  /// Subtitle text style
  final TextStyle? subtitleStyle;

  /// Whether to show verify button (default: true)
  final bool showVerifyButton;

  /// Verify button text
  final String verifyButtonText;

  /// Resend button text
  final String resendButtonText;

  /// Whether to show resend button (default: true if onResendOtp is provided)
  final bool showResendButton;

  /// Resend cooldown time in seconds (default: 60)
  final int resendCooldownSeconds;

  /// Whether to auto-focus first field (default: true)
  final bool autoFocus;

  /// Whether to auto-send OTP when page opens (default: true if onSendOtp is provided)
  final bool autoSendOtp;

  /// API base URL (default: https://msgly.online)
  final String? apiBaseUrl;

  /// API Key for authentication
  final String? apiKey;

  /// Whether to show phone number input with country picker (default: true)
  final bool showPhoneInput;

  /// Initial country code (default: US)
  final String? initialCountryCode;

  /// Initial phone number
  final String? initialPhoneNumber;

  /// Verification code ID (returned from send API, used for resend)
  final String? verificationCodeId;

  /// App logo widget (displayed at the top)
  final Widget? logo;

  /// App logo height (default: 80)
  final double? logoHeight;

  /// App logo width (default: 80)
  final double? logoWidth;

  /// Custom font family for the entire page
  final String? fontFamily;

  /// Whether to show back button (default: true)
  final bool showBackButton;

  /// Custom back button icon
  final IconData? backButtonIcon;

  /// AppBar title (if null, uses title parameter)
  final String? appBarTitle;

  /// AppBar background color
  final Color? appBarColor;

  /// AppBar text color
  final Color? appBarTextColor;

  const OtpPage({
    Key? key,
    this.title,
    this.subtitle,
    this.otpLength = 6,
    this.onCompleted,
    this.onSendOtp,
    this.onResendOtp,
    this.backgroundColor,
    this.primaryColor,
    this.textColor,
    this.borderColor,
    this.filledBorderColor,
    this.buttonTextColor,
    this.buttonBackgroundColor,
    this.resendButtonTextColor,
    this.titleStyle,
    this.subtitleStyle,
    this.showVerifyButton = true,
    this.verifyButtonText = 'Verify',
    this.resendButtonText = 'Resend Code',
    this.showResendButton = true,
    this.resendCooldownSeconds = 60,
    this.autoFocus = true,
    this.autoSendOtp = true,
    this.apiBaseUrl,
    this.apiKey,
    this.showPhoneInput = true,
    this.initialCountryCode,
    this.initialPhoneNumber,
    this.verificationCodeId,
    this.logo,
    this.logoHeight,
    this.logoWidth,
    this.fontFamily,
    this.showBackButton = true,
    this.backButtonIcon,
    this.appBarTitle,
    this.appBarColor,
    this.appBarTextColor,
  }) : super(key: key);

  /// Navigate to OTP page
  static Future<String?> navigate({
    required BuildContext context,
    String? title,
    String? subtitle,
    int otpLength = 6,
    Function(String otp)? onCompleted,
    Future<bool> Function()? onSendOtp,
    Future<bool> Function()? onResendOtp,
    Color? backgroundColor,
    Color? primaryColor,
    Color? textColor,
    Color? borderColor,
    Color? filledBorderColor,
    Color? buttonTextColor,
    Color? buttonBackgroundColor,
    Color? resendButtonTextColor,
    TextStyle? titleStyle,
    TextStyle? subtitleStyle,
    bool showVerifyButton = true,
    String verifyButtonText = 'Verify',
    String resendButtonText = 'Resend Code',
    bool showResendButton = true,
    int resendCooldownSeconds = 60,
    bool autoFocus = true,
    bool autoSendOtp = true,
    String? apiBaseUrl,
    String? apiKey,
    bool showPhoneInput = true,
    String? initialCountryCode,
    String? initialPhoneNumber,
    Widget? logo,
    double? logoHeight,
    double? logoWidth,
    String? fontFamily,
    bool showBackButton = true,
    IconData? backButtonIcon,
    String? appBarTitle,
    Color? appBarColor,
    Color? appBarTextColor,
  }) {
    return Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (context) => OtpPage(
          title: title,
          subtitle: subtitle,
          otpLength: otpLength,
          onCompleted: onCompleted,
          onSendOtp: onSendOtp,
          onResendOtp: onResendOtp,
          backgroundColor: backgroundColor,
          primaryColor: primaryColor,
          textColor: textColor,
          borderColor: borderColor,
          filledBorderColor: filledBorderColor,
          buttonTextColor: buttonTextColor,
          buttonBackgroundColor: buttonBackgroundColor,
          resendButtonTextColor: resendButtonTextColor,
          titleStyle: titleStyle,
          subtitleStyle: subtitleStyle,
          showVerifyButton: showVerifyButton,
          verifyButtonText: verifyButtonText,
          resendButtonText: resendButtonText,
          showResendButton: showResendButton,
          resendCooldownSeconds: resendCooldownSeconds,
          autoFocus: autoFocus,
          autoSendOtp: autoSendOtp,
          apiBaseUrl: apiBaseUrl,
          apiKey: apiKey,
          showPhoneInput: showPhoneInput,
          initialCountryCode: initialCountryCode,
          initialPhoneNumber: initialPhoneNumber,
          logo: logo,
          logoHeight: logoHeight,
          logoWidth: logoWidth,
          fontFamily: fontFamily,
          showBackButton: showBackButton,
          backButtonIcon: backButtonIcon,
          appBarTitle: appBarTitle,
          appBarColor: appBarColor,
          appBarTextColor: appBarTextColor,
        ),
      ),
    );
  }

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;
  String _otp = '';
  bool _isSendingOtp = false;
  bool _isResendingOtp = false;
  bool _otpSent = false;
  String? _errorMessage;
  int _resendCooldown = 0;
  Timer? _resendTimer;

  // Phone number fields
  late TextEditingController _phoneController;
  CountryCode _selectedCountry = CountryCode.fromCode('US');
  String? _verificationCodeId;
  bool _phoneNumberEntered = false;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      widget.otpLength,
      (index) => TextEditingController(),
    );
    _focusNodes = List.generate(widget.otpLength, (index) => FocusNode());

    // Initialize phone controller
    _phoneController = TextEditingController(
      text: widget.initialPhoneNumber ?? '',
    );

    // Initialize country code
    if (widget.initialCountryCode != null) {
      try {
        final country = CountryCode.fromCode(widget.initialCountryCode!);
        _selectedCountry = country;
      } catch (e) {
        // Use default if country code is invalid
        _selectedCountry = CountryCode.fromCode('US');
      }
    }

    _verificationCodeId = widget.verificationCodeId;

    // Check if phone number is already entered
    if (widget.initialPhoneNumber != null &&
        widget.initialPhoneNumber!.isNotEmpty) {
      _phoneNumberEntered = true;
    }

    // Add listener to phone controller for auto-send
    if (widget.showPhoneInput && widget.autoSendOtp) {
      _phoneController.addListener(_onPhoneNumberChanged);
    }

    if (widget.autoFocus && !widget.showPhoneInput) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _focusNodes[0].requestFocus();
      });
    }

    // Auto-send OTP when page opens (if phone input is disabled)
    if (!widget.showPhoneInput &&
        widget.autoSendOtp &&
        widget.onSendOtp != null &&
        !_otpSent) {
      _sendOtp();
    }
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _phoneController.dispose();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _onPhoneNumberChanged() {
    final phone = _phoneController.text.trim();
    // Auto-send when phone number is entered (minimum 7 digits)
    if (phone.length >= 7 &&
        !_phoneNumberEntered &&
        !_isSendingOtp &&
        widget.autoSendOtp) {
      // Debounce: wait a bit before sending
      Future.delayed(const Duration(milliseconds: 500), () {
        if (_phoneController.text.trim().length >= 7 &&
            !_phoneNumberEntered &&
            mounted) {
          _sendOtp();
        }
      });
    }
  }

  void _onChanged(int index, String value) {
    if (value.length > 1) {
      // Handle paste or multiple characters
      _handlePaste(value, index);
      return;
    }

    if (value.isNotEmpty) {
      _controllers[index].text = value;
      _updateOtp();
      if (index < widget.otpLength - 1) {
        _focusNodes[index + 1].requestFocus();
      } else {
        _focusNodes[index].unfocus();
        if (widget.onCompleted != null && _otp.length == widget.otpLength) {
          widget.onCompleted!(_otp);
        }
      }
    } else {
      _controllers[index].text = '';
      _updateOtp();
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
      }
    }
  }

  void _handlePaste(String pastedValue, int startIndex) {
    // Remove non-numeric characters
    final numericValue = pastedValue.replaceAll(RegExp(r'[^0-9]'), '');

    for (
      int i = 0;
      i < numericValue.length && (startIndex + i) < widget.otpLength;
      i++
    ) {
      _controllers[startIndex + i].text = numericValue[i];
    }

    _updateOtp();

    // Focus on the last filled field or next empty field
    final nextIndex = (startIndex + numericValue.length).clamp(
      0,
      widget.otpLength - 1,
    );
    _focusNodes[nextIndex].requestFocus();

    if (_otp.length == widget.otpLength && widget.onCompleted != null) {
      widget.onCompleted!(_otp);
    }
  }

  void _updateOtp() {
    setState(() {
      _otp = _controllers.map((controller) => controller.text).join();
    });
  }

  Future<void> _sendOtp() async {
    // Use custom API if provided
    if (widget.onSendOtp != null) {
      setState(() {
        _isSendingOtp = true;
        _errorMessage = null;
      });

      try {
        final success = await widget.onSendOtp!();
        setState(() {
          _isSendingOtp = false;
          _otpSent = success;
          if (!success) {
            _errorMessage = 'Failed to send OTP. Please try again.';
          }
        });

        if (success && widget.showResendButton && widget.onResendOtp != null) {
          _startResendCooldown();
        }
      } catch (e) {
        setState(() {
          _isSendingOtp = false;
          _errorMessage = 'Error sending OTP: ${e.toString()}';
        });
      }
      return;
    }

    // Use built-in API
    if (widget.apiBaseUrl == null || widget.apiKey == null) {
      setState(() {
        _errorMessage = 'API configuration is missing';
      });
      return;
    }

    final phoneNumber = _getFullPhoneNumber();
    if (phoneNumber.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter a valid phone number';
      });
      return;
    }

    setState(() {
      _isSendingOtp = true;
      _errorMessage = null;
    });

    try {
      final url = Uri.parse('${widget.apiBaseUrl}/api/v1/verification/send');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-Request-Source': 'api_docs',
          'X-API-Key': widget.apiKey!,
        },
        body: jsonEncode({'phoneNumber': phoneNumber}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _isSendingOtp = false;
          _otpSent = true;
          _verificationCodeId = data['verificationCodeId']?.toString();
          _phoneNumberEntered = true;
        });

        // Focus on first OTP field
        if (widget.autoFocus) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _focusNodes[0].requestFocus();
          });
        }

        if (widget.showResendButton) {
          _startResendCooldown();
        }
      } else {
        final errorData = jsonDecode(response.body);
        setState(() {
          _isSendingOtp = false;
          _errorMessage =
              errorData['message'] ?? 'Failed to send OTP. Please try again.';
        });
      }
    } catch (e) {
      setState(() {
        _isSendingOtp = false;
        _errorMessage = 'Error sending OTP: ${e.toString()}';
      });
    }
  }

  String _getFullPhoneNumber() {
    if (!widget.showPhoneInput) return '';
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) return '';
    return '${_selectedCountry.dialCode}$phone';
  }

  Future<void> _resendOtp() async {
    if (_resendCooldown > 0) return;

    // Use custom API if provided
    if (widget.onResendOtp != null) {
      setState(() {
        _isResendingOtp = true;
        _errorMessage = null;
      });

      try {
        final success = await widget.onResendOtp!();
        setState(() {
          _isResendingOtp = false;
          if (success) {
            _otpSent = true;
            _startResendCooldown();
          } else {
            _errorMessage = 'Failed to resend OTP. Please try again.';
          }
        });
      } catch (e) {
        setState(() {
          _isResendingOtp = false;
          _errorMessage = 'Error resending OTP: ${e.toString()}';
        });
      }
      return;
    }

    // Use built-in API
    if (widget.apiBaseUrl == null || _verificationCodeId == null) {
      setState(() {
        _errorMessage = 'Cannot resend: verification code ID is missing';
      });
      return;
    }

    setState(() {
      _isResendingOtp = true;
      _errorMessage = null;
    });

    try {
      final url = Uri.parse('${widget.apiBaseUrl}/api/v1/verification/resend');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'X-Request-Source': 'api_docs',
        },
        body: jsonEncode({'verificationCodeId': _verificationCodeId}),
      );

      if (response.statusCode == 200) {
        setState(() {
          _isResendingOtp = false;
          _otpSent = true;
          _startResendCooldown();
        });
      } else {
        final errorData = jsonDecode(response.body);
        setState(() {
          _isResendingOtp = false;
          _errorMessage =
              errorData['message'] ?? 'Failed to resend OTP. Please try again.';
        });
      }
    } catch (e) {
      setState(() {
        _isResendingOtp = false;
        _errorMessage = 'Error resending OTP: ${e.toString()}';
      });
    }
  }

  void _startResendCooldown() {
    _resendCooldown = widget.resendCooldownSeconds;
    _resendTimer?.cancel();
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCooldown > 0) {
        setState(() {
          _resendCooldown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _verifyOtp() {
    if (_otp.length == widget.otpLength) {
      Navigator.of(context).pop(_otp);
      if (widget.onCompleted != null) {
        widget.onCompleted!(_otp);
      }
    }
  }

  Color _getBorderColor(int index) {
    if (_controllers[index].text.isNotEmpty) {
      return widget.filledBorderColor ??
          widget.primaryColor ??
          Theme.of(context).primaryColor;
    }
    return widget.borderColor ?? Colors.grey.shade300;
  }

  TextStyle _getTextStyle({
    required TextStyle? customStyle,
    required TextStyle defaultStyle,
  }) {
    if (customStyle != null) {
      return customStyle.copyWith(fontFamily: widget.fontFamily);
    }
    return defaultStyle.copyWith(fontFamily: widget.fontFamily);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor =
        widget.backgroundColor ?? theme.scaffoldBackgroundColor;
    final primaryColor = widget.primaryColor ?? theme.primaryColor;
    final textColor =
        widget.textColor ?? theme.textTheme.bodyLarge?.color ?? Colors.black;
    final buttonTextColor = widget.buttonTextColor ?? Colors.white;
    final buttonBackgroundColor = widget.buttonBackgroundColor ?? primaryColor;
    final appBarColor = widget.appBarColor ?? primaryColor;
    final appBarTextColor = widget.appBarTextColor ?? Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          widget.appBarTitle ?? widget.title ?? 'Verify OTP',
          style: TextStyle(
            color: appBarTextColor,
            fontFamily: widget.fontFamily,
          ),
        ),
        backgroundColor: appBarColor,
        leading: widget.showBackButton
            ? IconButton(
                icon: Icon(
                  widget.backButtonIcon ?? Icons.arrow_back,
                  color: appBarTextColor,
                ),
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo
              if (widget.logo != null) ...[
                Center(
                  child: SizedBox(
                    height: widget.logoHeight ?? 80,
                    width: widget.logoWidth ?? 80,
                    child: widget.logo,
                  ),
                ),
                const SizedBox(height: 32),
              ],

              // Title
              if (widget.title != null)
                Text(
                  widget.title!,
                  style: _getTextStyle(
                    customStyle: widget.titleStyle,
                    defaultStyle:
                        theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ) ??
                        TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                  ),
                  textAlign: TextAlign.center,
                ),

              // Subtitle
              if (widget.subtitle != null) ...[
                const SizedBox(height: 8),
                Text(
                  widget.subtitle!,
                  style: _getTextStyle(
                    customStyle: widget.subtitleStyle,
                    defaultStyle:
                        theme.textTheme.bodyMedium?.copyWith(
                          color: textColor.withOpacity(0.7),
                        ) ??
                        TextStyle(
                          fontSize: 16,
                          color: textColor.withOpacity(0.7),
                        ),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              // Phone Number Input (if enabled)
              if (widget.showPhoneInput && !_phoneNumberEntered) ...[
                const SizedBox(height: 32),
                Row(
                  children: [
                    // Country Code Picker
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: widget.borderColor ?? Colors.grey.shade300,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: CountryCodePicker(
                        onChanged: (CountryCode countryCode) {
                          setState(() {
                            _selectedCountry = countryCode;
                          });
                        },
                        initialSelection: _selectedCountry.code,
                        favorite: ['+1', '+966', '+971', '+20'],
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                        flagWidth: 24,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        textStyle: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontFamily: widget.fontFamily,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Phone Number Input
                    Expanded(
                      child: TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 16,
                          fontFamily: widget.fontFamily,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Phone Number',
                          hintStyle: TextStyle(
                            color: textColor.withOpacity(0.5),
                            fontFamily: widget.fontFamily,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: widget.borderColor ?? Colors.grey.shade300,
                              width: 1.5,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: widget.borderColor ?? Colors.grey.shade300,
                              width: 1.5,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: primaryColor,
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                        onChanged: (value) {
                          setState(() {
                            _errorMessage = null;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Send OTP Button
                ElevatedButton(
                  onPressed:
                      (_phoneController.text.trim().isNotEmpty &&
                          !_isSendingOtp)
                      ? _sendOtp
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBackgroundColor,
                    foregroundColor: buttonTextColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: _isSendingOtp
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : Text(
                          'Send OTP',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            fontFamily: widget.fontFamily,
                          ),
                        ),
                ),
              ],

              // Loading indicator or error message
              if (_isSendingOtp && widget.showPhoneInput) ...[
                const SizedBox(height: 16),
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 8),
                Text(
                  'Sending OTP...',
                  style: TextStyle(
                    color: textColor.withOpacity(0.7),
                    fontFamily: widget.fontFamily,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],

              if (_errorMessage != null && !_isSendingOtp) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: Colors.red.shade700,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(
                            color: Colors.red.shade700,
                            fontSize: 12,
                            fontFamily: widget.fontFamily,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // OTP Input Fields (only show if phone number is entered or phone input is disabled)
              if (!widget.showPhoneInput || _phoneNumberEntered) ...[
                const SizedBox(height: 48),

                // OTP Input Fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(
                    widget.otpLength,
                    (index) => _buildOtpField(index, primaryColor, textColor),
                  ),
                ),
              ],

              const SizedBox(height: 32),

              // Verify Button
              if (widget.showVerifyButton &&
                  (!widget.showPhoneInput || _phoneNumberEntered))
                ElevatedButton(
                  onPressed: (_otp.length == widget.otpLength && !_isSendingOtp)
                      ? _verifyOtp
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonBackgroundColor,
                    foregroundColor: buttonTextColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  child: Text(
                    widget.verifyButtonText,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      fontFamily: widget.fontFamily,
                    ),
                  ),
                ),

              // Resend Button
              if (widget.showResendButton &&
                  widget.onResendOtp != null &&
                  !_isSendingOtp &&
                  (!widget.showPhoneInput || _phoneNumberEntered)) ...[
                const SizedBox(height: 16),
                Center(
                  child: _isResendingOtp
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  widget.resendButtonTextColor ??
                                      widget.primaryColor ??
                                      primaryColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Resending...',
                              style: TextStyle(
                                color:
                                    widget.resendButtonTextColor ??
                                    widget.primaryColor ??
                                    primaryColor,
                                fontSize: 14,
                                fontFamily: widget.fontFamily,
                              ),
                            ),
                          ],
                        )
                      : TextButton(
                          onPressed: _resendCooldown > 0 ? null : _resendOtp,
                          child: Text(
                            _resendCooldown > 0
                                ? 'Resend code in ${_resendCooldown}s'
                                : widget.resendButtonText,
                            style: TextStyle(
                              color: _resendCooldown > 0
                                  ? Colors.grey
                                  : (widget.resendButtonTextColor ??
                                        widget.primaryColor ??
                                        primaryColor),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: widget.fontFamily,
                            ),
                          ),
                        ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(int index, Color primaryColor, Color textColor) {
    return SizedBox(
      width: 50,
      height: 60,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textColor,
          fontFamily: widget.fontFamily,
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: _getBorderColor(index), width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: _getBorderColor(index), width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: primaryColor, width: 2),
          ),
          filled: true,
          fillColor: _controllers[index].text.isNotEmpty
              ? (widget.filledBorderColor ?? primaryColor).withOpacity(0.1)
              : Colors.transparent,
        ),
        onChanged: (value) => _onChanged(index, value),
        onTap: () {
          _controllers[index].selection = TextSelection.fromPosition(
            TextPosition(offset: _controllers[index].text.length),
          );
        },
      ),
    );
  }
}
