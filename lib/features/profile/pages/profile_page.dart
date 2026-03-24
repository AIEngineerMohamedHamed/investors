import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';
import 'package:invistor_side_asser/core/utilis/constants/sizes.dart';

import '../widgets/sign_out.dart';


class AppSettingsScreen extends StatefulWidget {
  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  bool isRatingEnabled = true;
  bool isWalletCloudEnabled = false;
  Future<void> _openCamera() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
       print('Image path: ${image.path}');
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'App Setting',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

             Row(
              children: [
                Stack(
                  children: [
                    // الدائرة الخارجية (الإطار الأسود)
                    Container(
                      padding: const EdgeInsets.all(3), // سمك الإطار الأسود
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B1B2F), // نفس لون زرار الكاميرا
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 40,
                        backgroundImage: AssetImage('assets/images/person.jpg'),
                      ),
                    ),

                    // زرار الكاميرا الصغير
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: _openCamera,
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1B1B2F),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2), // الفاصل الأبيض
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),                const SizedBox(width: 15),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Henry Cavil', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text('Investor', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text('Martinsmith27@gmail.com', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined))
              ],
            ),

            const SizedBox(height: 30),
            const Text('General', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),

            // --- قائمة الإعدادات العامة ---
            _buildSettingItem( Icons.notifications_active_outlined, 'Notification', 'Turn on or off Notification setting',() {

            }),
            _buildSettingItem(Icons.person_outline, 'Personal Information', null,() {

            }),
            _buildSettingItem(Icons.assignment_outlined, 'Agreements', 'View Agreement Policy',() {

            }),
            _buildSettingItem(Icons.language, 'Language', 'Change App Language',() {

            }),
            _buildSettingItem(Icons.nights_stay_outlined, 'Theme', 'Change App theme',() {

            }),
            _buildSettingItem(Icons.lock_outline, 'Password', 'Set App Password',() {

            },),

            const SizedBox(height: 20),
            const Text('App Configuration', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),

           _buildSwitchItem(
            icon: Icons.language,
            title: "Wallet",
            subtitle: "Change Wallet Settings",
            value: isRatingEnabled,
            onChanged: (newValue) {
              setState(() {
                isRatingEnabled = newValue;
              });
            },
          ),

            _buildSwitchItem(
              icon: Icons.star_border,
              title: "Rating",
              subtitle: "Enable Rating",
              value: isWalletCloudEnabled,
              onChanged: (newValue) {
                setState(() {
                  isWalletCloudEnabled = newValue;
                });
              },
            ),
            spaceHeight(20),
            _buildSettingItem(Icons.logout, ' Log Out', ' ',() => showSignOutDialog(context),),

          ],
        ),
      ),
    );
  }

   Widget _buildSettingItem(IconData icon, String title, String? subtitle,VoidCallback ontap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: ColorManger.whiteColor, shape: BoxShape.circle,

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15), // شفافية 15% كما في الصورة
              blurRadius: 4, // قيمة الـ Blur
              spreadRadius: 0, // قيمة الـ Spread
              offset: const Offset(0, 0), // اتجاه الظل (X=0, Y=0)
            ),
          ],

        ),
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: ontap,
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged, // ضفنا دي عشان نبعت التغيير
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 8), // مسافة بسيطة بين العناصر
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 4,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.black),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Switch(
        value: value,
        onChanged: onChanged, // ربطناه هنا
        thumbColor: const WidgetStatePropertyAll(Colors.white),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ColorManger.primaryColor; // استبدليه بـ ColorManger.primaryColor
          }
          return Colors.grey.withOpacity(0.2);
        }),
        trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
      ),
    );
  }}