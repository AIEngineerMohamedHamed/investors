import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';
import 'package:invistor_side_asser/core/utilis/constants/sizes.dart';
import 'package:invistor_side_asser/features/provider/pages/provider_page.dart';
import 'package:invistor_side_asser/features/users/presentation/pages/user_pages.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String selectedDay = 'Today';
  final List<String> days = [
    'Today',
    'Yesterday',
    'Monday',
    'Tuesday',
    'Wednesday',
  ];
  final List<Map<String, String>> _allCountries = [
    {
      "no": "01",
      "name": "Spain",
      "orders": "200+",
      "revenue": "20M",
      "flag": "🇪🇸",
    },
    {
      "no": "02",
      "name": "Scotland",
      "orders": "200+",
      "revenue": "150M",
      "flag": "🏴󠁧󠁢󠁳󠁣󠁴󠁿",
    },
    {
      "no": "03",
      "name": "Egypt",
      "orders": "500+",
      "revenue": "45M",
      "flag": "🇪🇬",
    },
    {
      "no": "04",
      "name": "Italy",
      "orders": "300+",
      "revenue": "30M",
      "flag": "🇮🇹",
    },
    {
      "no": "05",
      "name": "Brazil",
      "orders": "450+",
      "revenue": "25M",
      "flag": "🇧🇷",
    },
    {
      "no": "06",
      "name": "France",
      "orders": "280+",
      "revenue": "60M",
      "flag": "🇫🇷",
    },
    {
      "no": "07",
      "name": "Germany",
      "orders": "600+",
      "revenue": "90M",
      "flag": "🇩🇪",
    },
    {
      "no": "08",
      "name": "Japan",
      "orders": "150+",
      "revenue": "110M",
      "flag": "🇯🇵",
    },
  ];

  late List<Map<String, String>> _displayedCountries;

  @override
  void initState() {
    super.initState();
    _displayedCountries = _allCountries.sublist(0, 2); // البدء بأول دولتين
  }

  void _loadMore() {
    setState(() {
      int nextCount = _displayedCountries.length + 3; // إضافة 3 دول
      if (nextCount > _allCountries.length) nextCount = _allCountries.length;
      _displayedCountries = _allCountries.sublist(0, nextCount);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManger.whiteColor,
      appBar: AppBar(
        title: Text(
          "Dashboard",
          style: TextStyle(
            color: ColorManger.primaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: ColorManger.whiteColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Overview",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: ColorManger.subtitleColor,
              ),
            ),
            const SizedBox(height: 15),
            _buildQuickStats(), // الكروت الأربعة العلوية
            const SizedBox(height: 25),
            _buildSectionHeader("Overall Growth", " "),
            _buildLineChartCard(), // الرسم البياني المنحني
            const SizedBox(height: 25),
            _buildSectionHeader("Overall Profitability", "Last Month"),
            spaceHeight(10),
            _buildBarChartCard(), // الرسم البياني للأعمدة
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSectionHeader("Geographic Insights", "Today"),
                _buildDaySelector(),
              ],
            ),
            _buildGeographicTable(), // جدول الدول
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.6,
      children: [
        _statCard("Total Revenue", "800k", "12.0%", () {}),
        _statCard("Net Profit", "300+", "8.15%", () {}),
        _statCard("Active Users", "200+", "7.30%", () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => UsersScreen()),
          );
        }),
        _statCard("Active Provider", "2.5M", "5.15%", () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProviderPage()),
          );
        }),
      ],
    );
  }

  Widget _statCard(String title, String val, String pct, VoidCallback ontap) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: const EdgeInsets.all(8), // زيادة الـ padding لراحة العين
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(
            20,
          ), // حواف دائرية أنعم كما في الصورة
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 100,
              spreadRadius: 0,
              offset: const Offset(0, 0),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // لجعل الكارت يأخذ مساحة المحتوى
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12), // مسافة بين العنوان والقيمة
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  val,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF444444), // لون رمادي داكن جداً قريب للأسود
                  ),
                ),
                // كبسولة النسبة المئوية
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManger
                        .containersColor, // لون خلفية بنفسجي فاتح جداً
                    borderRadius: BorderRadius.circular(
                      20,
                    ), // شكل الكبسولة (Stadium)
                  ),
                  child: Row(
                    children: [
                      Text(
                        pct,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.trending_up, // الأيقونة الموجودة في الصورة
                        size: 14,
                        color: Colors.black87,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChartCard() {
    return Container(
      width: 350,
      height: 300.6,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10), // الـ Radius من الصورة (10px)
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 100,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Stack(
        children: [
          LineChart(
            LineChartData(
              gridData: FlGridData(
                show: true,
                drawHorizontalLine: false,
                getDrawingVerticalLine: (v) => FlLine(
                  color: Colors.grey.withOpacity(0.1),
                  dashArray: [5, 5],
                ),
              ),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 22,
                    getTitlesWidget: (v, m) => Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        "${v.toInt()}%",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                topTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
                rightTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: false),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(10, 20),
                    const FlSpot(30, 15),
                    const FlSpot(50, 40),
                    const FlSpot(70, 60),
                    const FlSpot(100, 65),
                  ],
                  isCurved: true,
                  // اللون المستخدم من الصورة #090919
                  color: const Color(0xFF090919),
                  barWidth: 3,
                  dotData: FlDotData(
                    show: true,
                    getDotPainter: (s, p, b, i) => s.x == 70
                        ? FlDotCirclePainter(
                            radius: 4,
                            color: const Color(0xFF090919),
                            strokeWidth: 2,
                            strokeColor: Colors.white,
                          )
                        : FlDotCirclePainter(radius: 0),
                  ),
                  belowBarData: BarAreaData(
                    show: true,
                    // الـ Opacity 20% اللي موجودة في خصائص الصورة
                    color: const Color(0xFF090919).withOpacity(0.2),
                  ),
                ),
              ],
            ),
          ),
          // البدج الصغير اللي تحت
          Positioned(
            bottom: 60,
            left: 20,
            child: Container(
              width: 150,
              height: 25,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: ColorManger.primaryColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: const Text(
                  "70% MORE THAN USUAL",
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartCard() {
    return Container(
      width: 350,
      height: 257,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDADADA), width: 0.5),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _buildLegendItem("Revenue", const Color(0xFF090919)),
              const SizedBox(width: 16),
              _buildLegendItem(
                "Orders",
                const Color(0xFF109B05),
              ), // اللون الأخضر من الصورة
            ],
          ),
          Expanded(
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceAround,
                maxY: 100,
                barTouchData: BarTouchData(enabled: true),
                titlesData: FlTitlesData(
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      getTitlesWidget: (v, m) {
                        const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
                        if (v.toInt() >= 0 && v.toInt() < days.length) {
                          return Text(
                            days[v.toInt()],
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: true, reservedSize: 28),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: [
                  _makeBarGroup(0, 40, 70), // مثال لأعمدة ثنائية
                  _makeBarGroup(1, 20, 50),
                  _makeBarGroup(2, 30, 90),
                  _makeBarGroup(3, 10, 55),
                  _makeBarGroup(4, 50, 80),
                  _makeBarGroup(5, 20, 40),
                ],
              ),
            ),
          ),
        ],
      ),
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

  Widget _buildGeographicTable() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDADADA), width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 100,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          const Row(
            children: [
              Expanded(
                flex: 1,
                child: Text(
                  "No",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  "Country",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "Orders",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "Revenue",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const Divider(height: 30),
          ..._displayedCountries
              .map(
                (c) => Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Text(
                          c["no"]!,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Row(
                          children: [
                            Text(
                              c["flag"]!,
                              style: const TextStyle(fontSize: 18),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              c["name"]!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(flex: 2, child: Text(c["orders"]!)),
                      Expanded(
                        flex: 2,
                        child: Text(
                          c["revenue"]!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          if (_displayedCountries.length < _allCountries.length)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loadMore,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFEEEFFD),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Load More",
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, String s, {Widget? trailing}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15, top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87, // أو ColorManger.primaryColor
            ),
          ),
          // إذا مفيش trailing، ممكن نعرض نص افتراضي أو لا شيء
          trailing ?? const SizedBox.shrink(),
        ],
      ),
    );
  }

  Widget _buildDaySelector() {
    return Container(
      height: 30, // تحديد ارتفاع متناسق
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color:
            ColorManger.containersColor, // درجة فاتحة جداً تليق مع الـ Header
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: ColorManger.containersColor, // حدود زرقاء خفيفة
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedDay,
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: ColorManger.primaryColor,
            size: 18,
          ),
          elevation: 2,
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(12), // حواف القائمة لما تفتح
          style: TextStyle(
            color: ColorManger.primaryColor, // نفس اللون المطلوب للنص
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
          onChanged: (String? newValue) {},
          items: days.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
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
}
