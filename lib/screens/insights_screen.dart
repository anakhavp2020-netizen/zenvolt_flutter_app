import 'package:flutter/material.dart';

class InsightsScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;
  final bool showBottomNav;

  const InsightsScreen({
    super.key,
    this.onNavigate,
    this.showBottomNav = true,
  });

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  static const Color gold = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color cream = Color(0xFFF5F2E8);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color coral = Color(0xFFE94B55);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);

  // Sample prediction data
  final double previousBill = 2190;
  final double predictedBill = 2640;

  final int previousUnits = 284;
  final int predictedUnits = 342;

  double get difference => predictedBill - previousBill;

  double get percentage => (difference / previousBill) * 100;

  String money(double amount) {
    final value = amount.toStringAsFixed(0);

    return '₹${value.replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => ',')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      // Header
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: cream,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 78,

        title: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: charcoal,
                shape: BoxShape.circle,
                border: Border.all(color: gold, width: 2.5),
              ),
              child: const Icon(Icons.bolt_rounded, color: gold, size: 29),
            ),

            const SizedBox(width: 12),

            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Bill Prediction',
                    style: TextStyle(
                      color: charcoal,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'ML Forecast · April 2026',
                    style: TextStyle(
                      color: muted,
                      fontSize: 11,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: border),
                  ),
                  child: IconButton(
                    onPressed: showNotifications,
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: charcoal,
                    ),
                  ),
                ),

                Positioned(
                  right: -2,
                  top: -3,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: coral,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      '3',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      // Main content
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  forecastCard(),

                  const SizedBox(height: 15),

                  comparisonCards(),

                  const SizedBox(height: 15),

                  trendCard(),

                  const SizedBox(height: 15),

                  informationCard(),
                ],
              ),
            ),
          ),
        ),
      ),

      bottomNavigationBar: widget.showBottomNav ? bottomNavigation() : null,
    );
  }

  // ==========================================
  // NEXT MONTH FORECAST CARD
  // ==========================================

  Widget forecastCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: cardDecoration(),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Next Month Forecast (April)',
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),

                decoration: BoxDecoration(
                  color: gold.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.auto_awesome, color: charcoal, size: 12),

                    SizedBox(width: 4),

                    Text(
                      'Estimated Bill',
                      style: TextStyle(
                        color: charcoal,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      money(predictedBill),
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: charcoal,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Range: ₹2,510 - ₹2,780',
                      style: TextStyle(color: muted, fontSize: 11),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Text(
                    '$predictedUnits kWh',
                    style: const TextStyle(
                      color: charcoal,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Predicted units',
                    style: TextStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Divider(color: border),

          const SizedBox(height: 7),

          Row(
            children: [
              Expanded(
                child: Text(
                  'vs. Feb Actual (${money(previousBill)})',
                  style: const TextStyle(color: muted, fontSize: 11),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 5),

                decoration: BoxDecoration(
                  color: coral.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Text(
                  'Expected +${money(difference)} '
                  '(${percentage.toStringAsFixed(1)}%)',

                  style: const TextStyle(
                    color: coral,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================
  // PREVIOUS AND PREDICTED BILL
  // ==========================================

  Widget comparisonCards() {
    return Row(
      children: [
        Expanded(
          child: comparisonCard(
            title: 'Previous Actual (Feb)',
            amount: money(previousBill),
            units: '$previousUnits kWh',
            highlighted: false,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: comparisonCard(
            title: 'Predicted (Apr)',
            amount: money(predictedBill),
            units: '~$predictedUnits kWh (Est.)',
            highlighted: true,
          ),
        ),
      ],
    );
  }

  Widget comparisonCard({
    required String title,
    required String amount,
    required String units,
    required bool highlighted,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),

      decoration: cardDecoration(borderColor: highlighted ? gold : border),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(title, style: const TextStyle(color: muted, fontSize: 11)),

          const SizedBox(height: 8),

          Text(
            amount,
            style: const TextStyle(
              color: charcoal,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            units,
            style: const TextStyle(
              color: charcoal,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // HISTORICAL AND PREDICTED TREND
  // ==========================================

  Widget trendCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: cardDecoration(),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Historical & Predicted Trend',
                  style: TextStyle(
                    color: charcoal,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Icon(Icons.show_chart_rounded, color: lavender, size: 22),
            ],
          ),

          const SizedBox(height: 5),

          const Text(
            'Actual (Lavender) vs. AI Forecast (Gold)',
            style: TextStyle(color: muted, fontSize: 11),
          ),

          const SizedBox(height: 22),

          SizedBox(
            height: 145,
            width: double.infinity,

            child: CustomPaint(painter: PredictionChartPainter()),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              legendItem(lavender, 'Actual'),

              const SizedBox(width: 20),

              legendItem(gold, 'Predicted'),
            ],
          ),
        ],
      ),
    );
  }

  Widget legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,

          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),

        const SizedBox(width: 6),

        Text(label, style: const TextStyle(fontSize: 11, color: muted)),
      ],
    );
  }

  // ==========================================
  // HOW ESTIMATE IS CALCULATED
  // ==========================================

  Widget informationCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color(0xFFFFF3CF),
        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: gold.withValues(alpha: 0.5)),
      ),

      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.info_outline_rounded, color: charcoal, size: 21),

          SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'How this estimate is calculated',
                  style: TextStyle(
                    color: charcoal,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  'ZenVolt’s prediction model analyzes '
                  'your historical monthly bills, daily '
                  'kWh meter readings, and seasonal '
                  'cooling trends. Figures shown are '
                  'estimates for planning and are not '
                  'guaranteed utility bills.',

                  style: TextStyle(color: charcoal, fontSize: 12, height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // NOTIFICATIONS
  // ==========================================

  void showNotifications() {
    showModalBottomSheet(
      context: context,
      backgroundColor: cream,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),

      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const Text(
                  'Notifications',
                  style: TextStyle(
                    color: charcoal,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                notificationTile(
                  Icons.trending_up,
                  'Bill Increase Expected',
                  'Your predicted electricity bill '
                      'may increase by 20.5%.',
                  coral,
                ),

                notificationTile(
                  Icons.auto_awesome,
                  'New Prediction Available',
                  'Your April forecast is ready.',
                  lavender,
                ),

                notificationTile(
                  Icons.account_balance_wallet_outlined,
                  'Budget Reminder',
                  'Review your monthly energy budget.',
                  gold,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget notificationTile(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.2),
        child: Icon(icon, color: charcoal),
      ),

      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),

      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12)),
    );
  }

  // ==========================================
  // COMMON CARD DESIGN
  // ==========================================

  BoxDecoration cardDecoration({Color borderColor = border}) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: borderColor),
    );
  }

  // ==========================================
  // BOTTOM NAVIGATION BAR
  // ==========================================

  Widget bottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,

        border: Border(top: BorderSide(color: border)),
      ),

      child: SafeArea(
        top: false,

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),

          child: Row(
            children: [
              navigationItem(Icons.home_outlined, 'Home', 0),

              navigationItem(Icons.receipt_long_outlined, 'Bills', 1),

              navigationItem(Icons.insights_rounded, 'Insights', 2),

              navigationItem(Icons.smart_toy_outlined, 'Assistant', 3),

              navigationItem(Icons.person_outline, 'Profile', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget navigationItem(IconData icon, String label, int index) {
    final bool selected = index == 2;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,

        onTap: () {
          if (!selected) {
            widget.onNavigate?.call(index);
          }
        },

        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),

          decoration: BoxDecoration(
            color: selected ? gold.withValues(alpha: 0.30) : Colors.transparent,

            borderRadius: BorderRadius.circular(13),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [
              Icon(icon, color: charcoal, size: 23),

              const SizedBox(height: 4),

              Text(
                label,
                style: TextStyle(
                  color: charcoal,
                  fontSize: 10,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==============================================
// CUSTOM PREDICTION LINE CHART
// ==============================================

class PredictionChartPainter extends CustomPainter {
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color gold = Color(0xFFF5C842);
  static const Color coral = Color(0xFFE94B55);
  static const Color charcoal = Color(0xFF292638);

  final List<double> values = [1950, 1890, 2045, 2190, 2420, 2640];

  final List<String> months = ['Nov', 'Dec', 'Jan', 'Feb', 'Mar*', 'Apr*'];

  @override
  void paint(Canvas canvas, Size size) {
    const double left = 17;
    const double right = 17;
    const double top = 10;
    const double bottom = 25;

    final double chartWidth = size.width - left - right;

    final double chartHeight = size.height - top - bottom;

    const double minValue = 1700;
    const double maxValue = 2900;

    final List<Offset> points = [];

    // Horizontal grid lines
    final gridPaint = Paint()
      ..color = const Color(0xFFE8E3D8)
      ..strokeWidth = 1;

    for (int i = 0; i <= 3; i++) {
      final double y = top + chartHeight * i / 3;

      for (double x = left; x < size.width - right; x += 7) {
        final endX = (x + 3).clamp(left, size.width - right).toDouble();

        canvas.drawLine(Offset(x, y), Offset(endX, y), gridPaint);
      }
    }

    // Calculate point positions
    for (int i = 0; i < values.length; i++) {
      final double x = left + chartWidth * i / (values.length - 1);

      final double y =
          top +
          chartHeight * (1 - (values[i] - minValue) / (maxValue - minValue));

      points.add(Offset(x, y));
    }

    // Actual historical line
    final actualPaint = Paint()
      ..color = lavender
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 3; i++) {
      canvas.drawLine(points[i], points[i + 1], actualPaint);
    }

    // Predicted line
    final predictionPaint = Paint()
      ..color = gold
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    for (int i = 3; i < points.length - 1; i++) {
      drawDashedLine(canvas, points[i], points[i + 1], predictionPaint);
    }

    // Data points
    for (int i = 0; i < points.length; i++) {
      Color pointColor;

      if (i == points.length - 1) {
        pointColor = coral;
      } else if (i >= 4) {
        pointColor = gold;
      } else {
        pointColor = lavender;
      }

      canvas.drawCircle(
        points[i],
        i >= 4 ? 4.5 : 4,
        Paint()..color = pointColor,
      );

      if (i >= 4) {
        canvas.drawCircle(
          points[i],
          4.5,

          Paint()
            ..color = charcoal.withValues(alpha: 0.6)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.8,
        );
      }

      // Month labels
      final textPainter = TextPainter(
        text: TextSpan(
          text: months[i],

          style: TextStyle(
            color: i >= 4 ? charcoal : const Color(0xFF77727F),

            fontSize: 10,

            fontWeight: i >= 4 ? FontWeight.bold : FontWeight.normal,
          ),
        ),

        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,
        Offset(points[i].dx - textPainter.width / 2, size.height - 17),
      );
    }
  }

  void drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    const double dashWidth = 5;
    const double dashSpace = 4;

    final Offset difference = end - start;
    final double distance = difference.distance;

    if (distance == 0) return;

    final Offset direction = difference / distance;

    double current = 0;

    while (current < distance) {
      final double next = (current + dashWidth).clamp(0.0, distance).toDouble();

      canvas.drawLine(
        start + direction * current,
        start + direction * next,
        paint,
      );

      current += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant PredictionChartPainter oldDelegate) {
    return false;
  }
}
