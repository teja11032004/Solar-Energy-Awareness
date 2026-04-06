import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer';
import '../theme/colors.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _isLoading = false;

  Future<void> _verifyPhone() async {
    if (_phoneController.text.length < 10) return;
    setState(() {
      _isLoading = true;
    });

    String phoneNumber = "+91${_phoneController.text.trim()}";

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      verificationCompleted: (PhoneAuthCredential credential) async {
        // Auto-resolution (often works on Android)
        await FirebaseAuth.instance.signInWithCredential(credential);
        if (mounted) {
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        }
      },
      verificationFailed: (FirebaseAuthException e) {
        log('Verification failed: ${e.message}', error: e);
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(e.message ?? 'Verification Failed')),
          );
        }
      },
      codeSent: (String verificationId, int? resendToken) {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          Navigator.pushNamed(
            context,
            '/otp',
            arguments: verificationId,
          );
        }
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        // Handling timeout
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        title: const Text('Login'),
        backgroundColor: AppColors.solarYellow,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.solar_power, size: 100, color: AppColors.solarYellow),
            const SizedBox(height: 40),
            const Text(
              'Enter your Phone Number',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              onChanged: (value) {
                setState(() {}); // refresh the UI to enable/disable button
              },
              decoration: const InputDecoration(
                prefixText: '+91 ',
                labelText: 'Phone Number',
                border: OutlineInputBorder(),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColors.solarYellow, width: 2.0),
                ),
              ),
            ),
            const SizedBox(height: 30),
            _isLoading
                ? const CircularProgressIndicator(color: AppColors.solarYellow)
                : ElevatedButton(
                    onPressed: _phoneController.text.length == 10 ? _verifyPhone : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.solarYellow,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Send OTP', style: TextStyle(fontSize: 18, color: Colors.black)),
                  ),
          ],
        ),
      ),
    );
  }
}
