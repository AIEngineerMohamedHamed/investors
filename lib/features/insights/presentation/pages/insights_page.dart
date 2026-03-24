import 'package:flutter/material.dart';
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';

class InsightsScreen extends StatefulWidget {
  const InsightsScreen({super.key});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: ColorManger.whiteColor,
        elevation: 0,
        title: const Text(
          'Insights',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            const Text(
              'Insights',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 15),

            _buildExpansionCard(
              'Key Growth Trends',
              'Lorem ipsum, placeholder or dummy text used in typesetting and graphic design for previewing layouts.',
              initiallyExpanded: true,
            ),
            _buildExpansionCard(
              'Bottlenecks',
              'Lorem ipsum, placeholder or dummy text used in typesetting and graphic design for previewing layouts.',
              initiallyExpanded: true,
            ),
            _buildExpansionCard('Suggestions for Scaling', null),
            _buildExpansionCard('Regional Performance', null),

            const SizedBox(height: 25),
            const Text(
              'Actions Needed',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 15),

            // --- قسم قائمة الإجراءات ---
            _buildActionItem(
              Icons.person,
              'Improve Provider Response',
              () {},
            ),
            _buildActionItem(
              Icons.alt_route,
              'Improve Marketing Strategy',
              () {},
            ),
            _buildActionItem(Icons.campaign_outlined, 'Run Promotion', () {}),
            _buildActionItem(
              Icons.headset_mic_outlined,
              'Enhance Customer Support',
              () {},
            ),
            const SizedBox(
              height: 80,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionCard(
    String title,
    String? content, {
    bool initiallyExpanded = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06), // شفافية 6% كما في الصورة الجديدة
            blurRadius: 100, // قيمة الـ Blur العالية لشكل ناعم جداً
            spreadRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          children: content != null
              ? [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      bottom: 16,
                    ),
                    child: Text(
                      content,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                ]
              : [],
        ),
      ),
    );
  }

  Widget _buildActionItem(IconData icon, String title, VoidCallback ontap) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(

          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color:ColorManger.whiteColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15), // شفافية 15% كما في الصورة
                  blurRadius: 4, // قيمة الـ Blur
                  spreadRadius: 0, // قيمة الـ Spread
                  offset: const Offset(0, 0), // اتجاه الظل (X=0, Y=0)
                ),
              ],
            ),
            child: Icon(icon, color: ColorManger.primaryColor, size: 20),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            size: 14,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }
}
