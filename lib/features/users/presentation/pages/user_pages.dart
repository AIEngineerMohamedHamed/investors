import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../../core/utilis/constants/colors.dart';
import '../../../../core/widgets/custom_appbar.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.whiteColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
         leadingWidth: 70,
        leading: Padding(
          padding: const EdgeInsets.only(left: 0), // نفس محاذاة محتوى الصفحة
          child: Center(
            child: customCircleAvatar(
              iconData: Icons.arrow_back_ios_outlined,
              iconSize: 14, // أصغر لأن السهم بطبعه طويل
              radius: 18,
              onTap: () => Navigator.pop(context),
            ),
          ),
        ),
        title: const Text(
          'Users',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10), // نفس محاذاة محتوى الصفحة
            child: Center(
              child: customCircleAvatar(
                iconData: Icons.short_text,
                iconSize: 22, // أكبر لأنها أيقونة "عريضة"
                radius: 18,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildOverviewSection(),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Churn Analysis',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Last 2 Month',
                    style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              _buildChurnAnalysis(),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Users Overview',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Last Week',
                    style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                  ),
                ],
              ),
              const SizedBox(height: 5),

              _buildBarChartCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewSection() {
    return Container(
      padding: const EdgeInsets.all(0),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Overview',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              Text(
                'Last 1 Month',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ],
          ),
          const SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Total Users', '80k+', '+18.2%', true),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Active Users', '300+', '3.85%', true),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total Retention Rate',
                  '20%',
                  '3.44%',
                  true,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Churn Rate', '8.6%', '0.05%', true),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String percentage,
    bool isPositive,
  ) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.06,
            ), // شفافية 6% كما في الصورة الجديدة
            blurRadius: 100, // قيمة الـ Blur العالية لشكل ناعم جداً
            spreadRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
        color: ColorManger.whiteColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),

          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Container(
                height: 20,
                width: 60,

                decoration: BoxDecoration(
                  color: ColorManger.containersColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Row(
                    children: [
                      Icon(
                        isPositive ? Icons.trending_up : Icons.arrow_downward,
                        size: 12,
                        color: isPositive
                            ? ColorManger.primaryColor
                            : Colors.red,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        percentage,
                        style: TextStyle(
                          fontSize: 12,
                          color: isPositive
                              ? ColorManger.primaryColor
                              : Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChurnAnalysis() {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.06,
            ), // شفافية 6% كما في الصورة الجديدة
            blurRadius: 100,
            spreadRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  height: 180,
                  child: CustomPaint(painter: DonutChartPainter()),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    _buildChurnItem(
                      'Net satisfied - 40%',
                      ColorManger.containersColor,
                    ),
                    const SizedBox(height: 8),
                    _buildChurnItem('Too expensive - 20%', Color(0xffDEF1FF)),
                    const SizedBox(height: 8),
                    _buildChurnItem(
                      'Found alternative - 33%',
                      Color(0xffFFF7EA),
                    ),
                    const SizedBox(height: 8),
                    _buildChurnItem('Other - 07%', Color(0xffFFE2DC)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChurnItem(String text, Color color) {
    return Container(

      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal:20, vertical: 10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(

        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color:
                    color ==
                        ColorManger
                            .containersColor // الأخضر الفاتح مثلاً
                    ? ColorManger.primaryColor
                    : color ==
                          const Color(0xffDEF1FF) // الأزرق
                    ? Color(0xff0D91F1)
                    : color ==
                          const Color(0xffFFF7EA) // الأصفر
                    ? Color(0xffe38800) // أو درجات البني المحمر للأصفر
                    : Color(0xffCA2200), // الأحمر للفاتح جداً
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildBarChartCard() {
    return Container(
      width: double.infinity,
      height: 300, // زدنا الارتفاع قليلاً ليعطي مساحة للمحاور
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFDADADA),
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 100,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الليجند (أسماء الأعمدة)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildLegendItem("New User", const Color(0xFF090919)), // اللون الأسود من الصورة
              const SizedBox(width: 16),
              _buildLegendItem("Returning Users", const Color(0xFF41AA00)), // اللون الأخضر الصحيح
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 100, // تمثل 100k
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  show: true,
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 30,
                      getTitlesWidget: (value, meta) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
                        if (value.toInt() >= 0 && value.toInt() < days.length) {
                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 10,
                            child: Text(
                              days[value.toInt()],
                              style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 45, // مساحة للـ "k"
                      interval: 20, // يظهر: 20, 40, 60, 80, 100
                      getTitlesWidget: (value, meta) {
                        if (value == 0) return const SizedBox();
                        // إضافة حرف k للأرقام كما في الصورة
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: Text(
                            '${value.toInt()}k',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF9E9E9E)),
                          ),
                        );
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 20,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: const Color(0xFFF2F2F2),
                    strokeWidth: 1,
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: [
                  _makeBarGroup(0, 40, 70),
                  _makeBarGroup(1, 25, 50),
                  _makeBarGroup(2, 45, 85),
                  _makeBarGroup(3, 30, 60),
                  _makeBarGroup(4, 55, 90),
                  _makeBarGroup(5, 20, 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

// دالة بناء المجموعات (العمودين بجانب بعضهما)
  BarChartGroupData _makeBarGroup(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y1,
          color: const Color(0xFF090919), // اللون الأسود
          width: 8,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
        ),
        BarChartRodData(
          toY: y2,
          color: const Color(0xFF41AA00), // اللون الأخضر
          width: 8,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(4),
          ),
        ),
      ],
     );
  }

// دالة بناء العناصر التوضيحية (Legend)
  Widget _buildLegendItem(String title, Color color) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          title,
          style: const TextStyle(fontSize: 12, color: Color(0xFF090919), fontWeight: FontWeight.w500),
        ),
      ],
    );
  }




}


class DonutChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    final strokeWidth = radius * 0.4; // Adjust thickness to match image
    final drawRadius = radius - (strokeWidth / 2);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // Data based on the visual slices in your image
    // Estimated percentages: Black (35%), Orange (25%), Red (10%), Blue (30%)
    final double startAngle = -math.pi / 2; // Starting at 12 o'clock

    // 1. Black Section (#090919)
    _drawArc(canvas, center, drawRadius, startAngle, 0.35, const Color(0xFF090919), paint);

    // 2. Orange Section (#E38800)
    _drawArc(canvas, center, drawRadius, startAngle + (2 * math.pi * 0.35), 0.25, const Color(0xFFE38800), paint);

    // 3. Red Section (#C92201)
    _drawArc(canvas, center, drawRadius, startAngle + (2 * math.pi * 0.60), 0.10, const Color(0xFFC92201), paint);

    // 4. Blue Section (#0D91F1)
    _drawArc(canvas, center, drawRadius, startAngle + (2 * math.pi * 0.70), 0.30, const Color(0xFF0D91F1), paint);

    // Center text "90%"
    _drawCenterText(canvas, center, "90%");
  }

  void _drawArc(Canvas canvas, Offset center, double radius, double startAngle, double sweepPercent, Color color, Paint paint) {
    paint.color = color;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      2 * math.pi * sweepPercent,
      false,
      paint,
    );
  }

  void _drawCenterText(Canvas canvas, Offset center, String text) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: Color(0xFF090919), // Dark color from your palette
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(center.dx - textPainter.width / 2, center.dy - textPainter.height / 2),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}