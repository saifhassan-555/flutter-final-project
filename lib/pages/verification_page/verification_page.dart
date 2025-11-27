import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_final_project/pages/create_new_password/create_new_password.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  final List<TextEditingController> _controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());

  int _secondsRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  // CHECK OTP COMPLETION
  void _checkOtpComplete() {
    String otp = _controllers.map((c) => c.text).join();

    if (otp.length == 4) {
      // TODO: Your backend OTP match check

      // GO TO NEXT PAGE
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => CreateNewPassword()),
      );
    }
  }

  // Auto move to next field
  void _onOtpChanged(String value, int index) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }

    _checkOtpComplete(); // ⭐ CHECK FOR COMPLETE OTP
  }

  Widget _otpBox(int index) {
    return SizedBox(
      width: 55,
      height: 60,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        onChanged: (value) => _onOtpChanged(value, index),
        decoration: InputDecoration(
          counterText: "",
          contentPadding: const EdgeInsets.all(0),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            const Text(
              "Enter Verification Code",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),

            const SizedBox(height: 8),

            const Text(
              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) => _otpBox(index)),
            ),

            const SizedBox(height: 25),

            Center(
              child: Text(
                "You can resend the code in $_secondsRemaining seconds",
                style: const TextStyle(color: Colors.black54, fontSize: 14),
              ),
            ),

            const SizedBox(height: 10),

            Center(
              child: GestureDetector(
                onTap: _secondsRemaining == 0
                    ? () {
                        setState(() {
                          _secondsRemaining = 60;
                          _startTimer();
                        });
                      }
                    : null,
                child: Text(
                  "Resend Code",
                  style: TextStyle(
                    color: _secondsRemaining == 0
                        ? const Color(0xFF108244)
                        : Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
