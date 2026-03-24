import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';
import 'dart:math' as math;

import 'package:invistor_side_asser/core/utilis/constants/sizes.dart';

class FinancialReportScreen extends StatefulWidget {
  const FinancialReportScreen({Key? key}) : super(key: key);

  @override
  State<FinancialReportScreen> createState() => _FinancialReportScreenState();
}

class _FinancialReportScreenState extends State<FinancialReportScreen> {
  String selectedFilter = 'Revenue';
  int _selectedRowIndex = 1;
  final List<Map<String, dynamic>> chartData = [
    {'month': 'Jan', 'profit': 150.0, 'expense': 80.0},
    {'month': 'Feb', 'profit': 80.0, 'expense': 120.0},
    {'month': 'Mar', 'profit': 200.0, 'expense': 100.0},
    {'month': 'Apr', 'profit': 120.0, 'expense': 140.0},
    {'month': 'May', 'profit': 180.0, 'expense': 90.0},
    {'month': 'Jun', 'profit': 140.0, 'expense': 110.0},
  ];

  final List<Map<String, String>> tableData = [
    {'name': 'Presentation Ads', 'date': '12 Jul', 'amount': '20 M'},
    {'name': 'Service Fees', 'date': '12 Jul', 'amount': '55 M'},
    {'name': 'Subscription Sales', 'date': '12 Jul', 'amount': '48 M'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _buildDownloadButtons(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Financial Report"),
        centerTitle: false,
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total Revenue',
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),

                _buildRevenueSection(),
                spaceHeight(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Overall Profitability',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Last 6 Month',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                spaceHeight(10),

                _buildBarChartCard(),
                spaceHeight(10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'Overall Profitability',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      'Last Month',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                _buildProfitabilitySection(),

              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Color(0xFF444444), // لون نص متناسق
          ),
        ),
      ],
    );
  }

  Widget _buildBarChartCard() {
    return Container(
      width: double.infinity,
      height: 257,
      padding: const EdgeInsets.fromLTRB(
        5,
        16,
        16,
        10,
      ), // تقليل المسافة اليسرى قليلاً
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(
          16,
        ), // مطابق لـ Radius 16px في التصميم
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(
              0.06,
            ), // مطابق لشفافية 6% في التصميم
            blurRadius: 100, // مطابق لـ Blur 100 في التصميم
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildLegendItem("Profit", const Color(0xFF090919)),
              const SizedBox(width: 16),
              _buildLegendItem("Expenses", const Color(0xFF109B05)),
            ],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                // رفع الحد الأقصى ليتناسب مع قيم الملايين
                maxY: 2000000,
                minY: 0,
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: 400000, // رسم خط شبكة كل 400k
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Colors.grey.withOpacity(0.1),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 45, // زيادة المساحة لتناسب نصوص مثل "800k"
                      interval: 200000, // إظهار رقم كل 200 ألف
                      getTitlesWidget: (value, meta) {
                        // تحويل الرقم إلى صيغة k أو M كما في الصورة
                        String text = '';
                        if (value >= 1000000) {
                          text = '${(value / 1000000).toStringAsFixed(0)}M';
                        } else if (value >= 1000) {
                          text = '${(value / 1000).toStringAsFixed(0)}k';
                        } else if (value == 0) {
                          return const SizedBox();
                        } else {
                          text = value.toInt().toString();
                        }

                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          space: 8,
                          child: Text(
                            text,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, m) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
                        if (v >= 0 && v < days.length) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              days[v.toInt()],
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: [
                  _makeGradientBarGroup(0, 300000, 1400000),
                  _makeGradientBarGroup(1, 500000, 1100000),
                  _makeGradientBarGroup(2, 900000, 1800000),
                  _makeGradientBarGroup(3, 250000, 1000000),
                  _makeGradientBarGroup(4, 700000, 1200000),
                  _makeGradientBarGroup(5, 200000, 600000),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // دالة إنشاء الأعمدة الثنائية مع التدرج اللوني (Gradient)
  BarChartGroupData _makeGradientBarGroup(
    int x,
    double ordersY,
    double revenueY,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        // عمود Orders (الأخضر المتدرج)
        BarChartRodData(
          toY: ordersY,
          width: 12,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          gradient: const LinearGradient(
            colors: [Color(0xFF109B05), Color(0xFF32CD32)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        // عمود Revenue (الداكن المتدرج)
        BarChartRodData(
          toY: revenueY,
          width: 12,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          gradient: const LinearGradient(
            colors: [Color(0xFF090919), Color(0xFF2D2D44)],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
      ],
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y1,
          color: const Color(0xFF2E7D32), // الأخضر الظاهر في الصورة
          width: 8,
          borderRadius: BorderRadius.circular(4),
        ),
        BarChartRodData(
          toY: y2,
          color: ColorManger.primaryColor, // اللون الداكن من Figma
          width: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildRevenueSection() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF000000).withOpacity(0.06),
            blurRadius: 100,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Revenue",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'last 7 days',
                  style: TextStyle(color: Color(0xff575757), fontSize: 11),
                ),
                const SizedBox(height: 12),
                const Text(
                  '30 M+',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: const [
                    Icon(
                      Icons.arrow_upward_outlined,
                      color: Colors.green,
                      size: 14,
                    ),
                    Text(
                      "6%",
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "vs last 7 days",
                        style: TextStyle(
                          color: Color(0xff575757),
                          fontSize: 10,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            flex: 5,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(
                  height: 80,
                  width: double.infinity,
                  child: CustomPaint(painter: CurvePainter()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfitabilitySection() {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white, // تغيير الخلفية للأبيض لتتناسب مع التصميم
        borderRadius: BorderRadius.circular(
          16,
        ), // مطابق لـ Radius 16px في الصورة
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06), // مطابق لشفافية 6%
            blurRadius: 100, // مطابق لـ Blur 100
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Overall Profitability',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                'Last 6 Month',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildDataTable(),
          const SizedBox(height: 16),
          _buildLoadMoreButton(),
         ],
      ),
    );
  }

  Widget _buildDataTable() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF090919), // اللون الداكن من التصميم
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: const [
              Expanded(
                flex: 1,
                child: Text(
                  "No.",
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  "Expenses On",
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "Expenses",
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "Revenue",
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
              SizedBox(width: 20),
            ],
          ),
        ),
        const SizedBox(height: 12),

        _buildInteractiveRow(0, "1", "Promotions/Ads", "12 M", "30 M"),
        _buildInteractiveRow(1, "2", "Service Fees", "12 M", "50 M"),
        _buildInteractiveRow(2, "3", "Subscription Sales", "12 M", "66 M"),
      ],
    );
  }
  Widget _buildDownloadButtons() {
    return Container(width:double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10,  vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: Row(
        children: [
           Expanded(
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFECECFF), // مطابق للصورة
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  "Download PDF",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
           Expanded(
            child: SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF090919), // مطابق للصورة
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  "Download Excel File",
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildInteractiveRow(
    int index,
    String no,
    String title,
    String exp,
    String rev,
  ) {
    bool isSelected = _selectedRowIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRowIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.white
              : Colors.transparent, // يصبح أبيض عند الضغط
          borderRadius: BorderRadius.circular(12),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Expanded(
              flex: 1,
              child: Text(
                no,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                title,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.w900 : FontWeight.bold,
                  fontSize: 12,
                  color: isSelected ? Colors.black : const Color(0xFF404044),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                exp,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                rev,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  color: isSelected ? Colors.black : const Color(0xFF090919),
                ),
              ),
            ),
            Icon(
              Icons.more_vert,
              color: isSelected ? Colors.black : Colors.grey,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadMoreButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFECECFF), // اللون الفاتح من التدرج
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          "Load More",
          style: TextStyle(
            color: Color(0xFF31338B),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class CurvePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // إعداد التدرج اللوني بناءً على الصور المرفقة
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFFECECFF), // اللون العلوي
          const Color(0xFF404044), // اللون السفلي
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color =
          const Color(0xFF404044) // استخدام اللون الداكن للخط الرئيسي
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..isAntiAlias = true;

    final path = Path();
    // نقطة البداية بناءً على شكل المنحنى في الصورة
    path.moveTo(0, size.height * 0.6);

    // رسم المنحنى باستخدام QuadraticBezier ليعطي الشكل الانسيابي
    path.quadraticBezierTo(
      size.width * 0.2,
      size.height * 0.2,
      size.width * 0.5,
      size.height * 0.5,
    );
    path.quadraticBezierTo(
      size.width * 0.8,
      size.height * 0.8,
      size.width,
      size.height * 0.1,
    );

    // إنشاء مسار التعبئة (الظل تحت المنحنى)
    final fillPath = Path.from(path);
    fillPath.lineTo(size.width, size.height);
    fillPath.lineTo(0, size.height);
    fillPath.close();

    // رسم التعبئة المتدرجة أولاً ثم الخط العلوي
    canvas.drawPath(fillPath, paint);
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
