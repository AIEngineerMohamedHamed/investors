import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:invistor_side_asser/core/utilis/constants/colors.dart';
import 'package:invistor_side_asser/core/utilis/constants/sizes.dart';

import '../../../core/widgets/custom_appbar.dart';

class ProviderPage extends StatefulWidget {
  const ProviderPage({super.key});

  @override
  State<ProviderPage> createState() => _ProviderPageState();
}

class _ProviderPageState extends State<ProviderPage> {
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
  String selectedDay = 'Today';
  final List<String> days = ['Today', 'Yesterday', 'Monday', 'Tuesday', 'Wednesday',"Sunday","Saturday","Friday","Saturday"];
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
          'Provider',
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              right: 10,
            ), // نفس محاذاة محتوى الصفحة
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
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
              spaceHeight(10),
              _buildOverviewSection(),
              spaceHeight(10),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'order overview',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'Last week',
                    style: TextStyle(fontSize: 12, color: Colors.grey[400]),
                  ),
                ],
              ),


              SizedBox(
                  height: 250, // حدد الارتفاع المناسب لك هنا
                  child:Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                    // تحديد ارتفاع الكانتينر الإجمالي ليكون متناسباً مع الشاشة
                    height: MediaQuery.of(context).size.height * 0.35, // يأخذ 35% من ارتفاع الشاشة
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 100,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // 1. العنوان أو الـ Legend (يأخذ مساحته الطبيعية)
                          _buildLegend(),

                          const SizedBox(height: 15),

                          // 2. الرسم البياني (يأخذ كل المساحة المتبقية "Expanded")
                          // هذا يمنع الـ Overflow لأن الـ Chart سيصغر حجمه تلقائياً ليناسب المكان
                          Expanded(
                            child: LineChart(
                              mainData(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
              ),
              spaceHeight(10),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildSectionHeader("Geographic Insights", "Today"),
                  _buildDaySelector()
                ],
              ),
              _buildGeographicTable(),

            ],
          ),
        ),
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
        color:ColorManger.containersColor,// درجة فاتحة جداً تليق مع الـ Header
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: ColorManger.containersColor,// حدود زرقاء خفيفة
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedDay,
          icon:   Icon(Icons.keyboard_arrow_down, color: ColorManger.primaryColor,  size: 18),
          elevation: 2,
          dropdownColor: Colors.white,
          borderRadius: BorderRadius.circular(12), // حواف القائمة لما تفتح
          style:   TextStyle(
              color: ColorManger.primaryColor, // نفس اللون المطلوب للنص
              fontSize: 12,
              fontWeight: FontWeight.bold
          ),
          onChanged: (String? newValue) {
          },
          items: days.map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value),
            );
          }).toList(),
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
            children: [
              Expanded(
                child: _buildStatCard('Total Orders', '80k+', '+18.2%', true),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Completed Order', '300+', '3.85%', true),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Pending Order', '20%', '3.44%', true),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Cancelled Order', '8.6%', '0.05%', true),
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
  Widget _buildLegend() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _legendItem("New Orders", const Color(0xff11142d)),
        const SizedBox(width: 10),
        _legendItem("Completed", const Color(0xff00a3ff)),
        const SizedBox(width: 10),
        _legendItem("Cancelled", const Color(0xffff9f00)),
      ],
    );
  }

  Widget _legendItem(String title, Color color) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  LineChartData mainData() {
    return LineChartData(
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 20, // لتحديد المسافات بين الخطوط الأفقية
        getDrawingHorizontalLine: (value) => FlLine(
          color: Colors.grey.withOpacity(0.1),
          strokeWidth: 1,
        ),
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 20,
            getTitlesWidget: (value, meta) => Text('${value.toInt()}k',
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
            reservedSize: 42,
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 1,
            getTitlesWidget: (value, meta) {
              switch (value.toInt()) {
                case 1: return const Text('Week 1');
                case 3: return const Text('Week 2');
                case 5: return const Text('Week 3');
                case 7: return const Text('Week 4');
              }
              return const Text('');
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      minX: 0,
      maxX: 8,
      minY: 0,
      maxY: 100,
      lineBarsData: [
        // New Orders - الخط الأسود
        _lineData(
          color: const Color(0xff11142d),
          spots: [
            const FlSpot(0, 20), const FlSpot(1, 40), const FlSpot(3, 42),
            const FlSpot(5, 70), const FlSpot(7, 90), const FlSpot(8, 92),
          ],
        ),
        // Completed - الخط الأزرق
        _lineData(
          color: const Color(0xff00a3ff),
          spots: [
            const FlSpot(0, 10), const FlSpot(2, 25), const FlSpot(4, 40),
            const FlSpot(6, 55), const FlSpot(8, 70),
          ],
        ),
        // Cancelled - الخط البرتقالي
        _lineData(
          color: const Color(0xffff9f00),
          spots: [
            const FlSpot(0, 15), const FlSpot(2, 30), const FlSpot(4, 20),
            const FlSpot(6, 25), const FlSpot(8, 35),
          ],
        ),
      ],
    );
  }

  LineChartBarData _lineData({required Color color, required List<FlSpot> spots}) {
    return LineChartBarData(
      spots: spots,
      isCurved: true, // لجعل الخط منحني كما في الصورة
      color: color,
      barWidth: 3,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false), // إخفاء النقاط على الخط
      belowBarData: BarAreaData(show: false),
    );
}}
