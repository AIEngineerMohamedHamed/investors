import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:country_picker/country_picker.dart'; // تأكد من إضافة هذه المكتبة
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';
import 'package:local_auth/local_auth.dart';

import '../main_page/main_page.dart';
// import '../main_page/main_page.dart'; // تأكد من المسار الصحيح

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LocalAuthentication auth = LocalAuthentication();

   Country? _selectedCountry = Country.parse('US');

  Future<void> _authenticate() async {
    try {
      bool canCheckBiometrics = await auth.canCheckBiometrics;
      if (canCheckBiometrics) {
        bool authenticated = await auth.authenticate(
          localizedReason: 'Login with your fingerprint',
          options: const AuthenticationOptions(
            stickyAuth: true,
            biometricOnly: true,
          ),
        );

        if (authenticated && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Success",style: TextStyle(color: ColorManger.primaryColor),)),
          );
          Navigator.push(context, MaterialPageRoute(builder:  (context) =>
            MainScreen()
           ,));
        }
      }
    } catch (e) {
      debugPrint("Authentication error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Text(
              'LOGIN',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.0,
                color: Color(0xFF1A1A2E),
              ),
            ),
            const SizedBox(height: 50),
            _buildLabel("Enter Phone Number"),
            const SizedBox(height: 8),

             Container(
              height: 55,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 15),
                  InkWell(
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        showPhoneCode: true,
                        onSelect: (Country country) {
                          setState(() {
                            _selectedCountry = country;
                          });
                        },
                      );
                    },
                    child: Row(
                      children: [
                        Text(
                          _selectedCountry?.flagEmoji ?? '🇺🇸',
                          style: const TextStyle(fontSize: 22),
                        ),
                        const SizedBox(width: 5),
                        const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
                      ],
                    ),
                  ),
                  const VerticalDivider(indent: 15, endIndent: 15),
                  Expanded(
                    child: TextField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: "+${_selectedCountry?.phoneCode ?? '1'} (000) 000-0000",
                        border: InputBorder.none,
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            _buildLabel("Enter your Pin Code"),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(4, (index) => _buildPinBox(context)),
            ),

            const SizedBox(height: 35),
            const Text("Or", style: TextStyle(color: Colors.grey, fontSize: 12)),
            const Text("Login with Biometric", style: TextStyle(color: Colors.grey, fontSize: 11)),
            const SizedBox(height: 30),

             GestureDetector(
              onTap: _authenticate,
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Enabled biometric Access",
                          style: TextStyle(color: Color(0xFF3F3D56), fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Login quickly and securely with the fingerprint stored on this device",
                          style: TextStyle(color: Colors.grey, fontSize: 10, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 15),
                  _buildFingerprintUI(),
                ],
              ),
            ),

            const SizedBox(height: 80),

             SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const MainScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0A0B1E),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 0,
                ),
                child: const Text('Login', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

   Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF3F3D56))),
    );
  }

  Widget _buildPinBox(BuildContext context) {
    return Container(
      width: 65,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        onChanged: (value) {
          if (value.length == 1) FocusScope.of(context).nextFocus();
          if (value.isEmpty) FocusScope.of(context).previousFocus();
        },
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        decoration: const InputDecoration(border: InputBorder.none, counterText: ""),
      ),
    );
  }

  Widget _buildFingerprintUI() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade100, width: 2)),
      child: Container(
        height: 60,
        width: 60,
        decoration: const BoxDecoration(color: Color(0xFF31338B), shape: BoxShape.circle),
        child: const Icon(Icons.fingerprint, color: Colors.white, size: 35),
      ),
    );
  }
}