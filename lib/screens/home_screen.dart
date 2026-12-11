import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userId;
  final ValueChanged<int>? onNavigate;
  final VoidCallback? onOpenAppliances;
  final bool showBottomNav;

  const HomeScreen({
    super.key,
    this.userName = 'User',
    this.userId = '',
    this.onNavigate,
    this.onOpenAppliances,
    this.showBottomNav = true,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ZenVolt colour palette
  static const Color cream = Color(0xFFF5F2E8);
  static const Color yellow = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color red = Color(0xFFE94B55);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);

  bool isDaily = true;
  int selectedIndex = 0;

  final List<double> dailyUsage = [12, 14, 13, 18, 15, 16, 14];

  final List<double> monthlyUsage = [245, 260, 284, 312];

  final List<String> dailyLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'Today'];

  final List<String> monthlyLabels = ['Dec', 'Jan', 'Feb', 'Mar'];

  String get greeting {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good morning';
    } else if (hour < 17) {
      return 'Good afternoon';
    } else {
      return 'Good evening';
    }
  }

  String get currentDate {
    final now = DateTime.now();

    const weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${weekdays[now.weekday - 1]}, '
        '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: charcoal,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Reusable white dashboard card
  Widget dashboardCard({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }

  // ZenVolt logo
  Widget zenVoltLogo() {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: charcoal,
        shape: BoxShape.circle,
        border: Border.all(color: yellow, width: 2),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 25,
            height: 28,
            decoration: BoxDecoration(
              border: Border.all(color: lavender),
              borderRadius: BorderRadius.circular(7),
            ),
          ),
          const Icon(Icons.bolt_rounded, color: yellow, size: 25),
          const Positioned(
            right: 6,
            top: 6,
            child: CircleAvatar(radius: 4, backgroundColor: red),
          ),
        ],
      ),
    );
  }

  // Header
  Widget buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Row(
        children: [
          zenVoltLogo(),
          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ZenVolt',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
                Text(
                  widget.userId.isEmpty
                      ? 'Smart Energy AI'
                      : 'ID: ${widget.userId}',
                  style: const TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),

          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: border),
                ),
                child: IconButton(
                  onPressed: () {
                    showMessage('You have 2 recent alerts');
                  },
                  icon: const Icon(
                    Icons.notifications_none_rounded,
                    color: charcoal,
                  ),
                ),
              ),
              const Positioned(
                right: -2,
                top: -3,
                child: CircleAvatar(
                  radius: 9,
                  backgroundColor: red,
                  child: Text(
                    '2',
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
        ],
      ),
    );
  }

  // Greeting and tariff
  Widget buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(currentDate, style: const TextStyle(fontSize: 11, color: muted)),

        const SizedBox(height: 5),

        Row(
          children: [
            Expanded(
              child: Text(
                '$greeting, ${widget.userName}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: charcoal,
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEDB5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.bolt, size: 13, color: charcoal),
                  Text(
                    '₹7.95/u',
                    style: TextStyle(fontSize: 10, color: charcoal),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // AI predicted bill
  Widget buildPredictionCard() {
    return dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Predicted Next Bill',
                      style: TextStyle(color: muted, fontSize: 12),
                    ),

                    const SizedBox(height: 5),

                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        const Text(
                          '₹2,480',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: charcoal,
                          ),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEDB5),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Text(
                            'AI Estimate',
                            style: TextStyle(fontSize: 10, color: charcoal),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: yellow,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.psychology_outlined, color: charcoal),
              ),
            ],
          ),

          const SizedBox(height: 8),
          const Divider(color: border),
          const SizedBox(height: 4),

          const Row(
            children: [
              Icon(Icons.trending_up, color: red, size: 16),
              SizedBox(width: 5),

              Expanded(
                child: Text(
                  'Expected +13.2% vs last bill',
                  style: TextStyle(color: red, fontSize: 10),
                ),
              ),

              Text(
                '312 kWh',
                style: TextStyle(
                  color: charcoal,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Previous bill and usage cards
  Widget buildComparisonCards() {
    return Row(
      children: [
        Expanded(
          child: dashboardCard(
            padding: const EdgeInsets.all(12),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Previous Bill',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
                SizedBox(height: 5),
                Text(
                  '₹2,190',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '284 kWh · Paid',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: dashboardCard(
            padding: const EdgeInsets.all(12),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Usage vs Last Month',
                  style: TextStyle(fontSize: 11, color: muted),
                ),
                SizedBox(height: 5),
                Text(
                  '+28 kWh',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: red,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '14.2 kWh/day avg',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Daily / Monthly chart toggle
  Widget chartTab(String title, bool daily) {
    final bool selected = isDaily == daily;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            isDaily = daily;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: selected ? yellow : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: charcoal,
            ),
          ),
        ),
      ),
    );
  }

  // Electricity consumption chart
  Widget buildConsumptionChart() {
    final values = isDaily ? dailyUsage : monthlyUsage;
    final labels = isDaily ? dailyLabels : monthlyLabels;

    final double maxValue = isDaily ? 20 : 350;

    return dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Electricity Consumption',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
              ),
              Icon(Icons.bar_chart_rounded, color: lavender, size: 20),
            ],
          ),

          const SizedBox(height: 3),

          const Text(
            'Peak usage between 7 PM - 11 PM',
            style: TextStyle(fontSize: 10, color: muted),
          ),

          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: cream,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: border),
            ),
            child: Row(
              children: [
                chartTab('Daily (kWh)', true),
                chartTab('Monthly (kWh)', false),
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 150,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(values.length, (index) {
                Color barColor = lavender;

                if (index == values.length - 1) {
                  barColor = yellow;
                } else if (isDaily && index == 3) {
                  barColor = red;
                }

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          values[index].toInt().toString(),
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: charcoal,
                          ),
                        ),

                        const SizedBox(height: 4),

                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: (values[index] / maxValue) * 105,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: barColor,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(5),
                            ),
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          labels[index],
                          style: const TextStyle(fontSize: 10, color: charcoal),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  // Monthly budget
  Widget buildBudgetCard() {
    const double budget = 2600;
    const double estimatedBill = 2480;
    const double progress = estimatedBill / budget;

    return dashboardCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Monthly Budget',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
              ),

              Text(
                '₹2,480 / ₹2,600',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: charcoal,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: const LinearProgressIndicator(
              value: progress,
              minHeight: 9,
              backgroundColor: cream,
              valueColor: AlwaysStoppedAnimation<Color>(yellow),
            ),
          ),

          const SizedBox(height: 9),

          const Row(
            children: [
              Expanded(
                child: Text(
                  '95% estimated · ₹120 remaining',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ),

              Text(
                'Goal ₹2600/mo',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: charcoal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Add Bill and Appliances buttons
  Widget buildActionButtons({VoidCallback? onPressed}) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: onPressed ??
                () {
                  if (widget.onNavigate != null) {
                    widget.onNavigate!(1);
                  } else {
                    showMessage('Add Bill page');
                  }
                },
            icon: const Icon(Icons.add_circle_outline, size: 18),
            label: const Text('Add Bill'),
            style: ElevatedButton.styleFrom(
              backgroundColor: yellow,
              foregroundColor: charcoal,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: ElevatedButton.icon(
            onPressed: widget.onOpenAppliances ??
                () {
                  showMessage('Appliances page');
                },
            icon: const Icon(Icons.electrical_services_outlined, size: 18),
            label: const Text('Appliances'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF0E7F7),
              foregroundColor: charcoal,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Reusable alert card
  Widget alertCard({
    required String title,
    required String description,
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
  }) {
    return dashboardCard(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.5,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Recent alerts
  Widget buildRecentAlerts() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Expanded(
              child: Text(
                'Recent Alerts',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: charcoal,
                ),
              ),
            ),

            Text('2 new', style: TextStyle(fontSize: 11, color: muted)),
          ],
        ),

        const SizedBox(height: 10),

        alertCard(
          title: 'High AC spike yesterday',
          description:
              '18.2 kWh recorded on Thursday — '
              '28% above your daily average.',
          icon: Icons.warning_amber_rounded,
          iconColor: red,
          iconBackground: const Color(0xFFFDE8E8),
        ),

        const SizedBox(height: 10),

        alertCard(
          title: 'Standby goal 82% complete',
          description:
              'You saved 14 kWh this month by '
              'switching off idle plugs.',
          icon: Icons.eco_outlined,
          iconColor: const Color(0xFF328568),
          iconBackground: const Color(0xFFE0F3EA),
        ),
      ],
    );
  }

  // Bottom navigation
  Widget buildBottomNavigation() {
    return NavigationBar(
      height: 66,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFFFEDB5),

      selectedIndex: 0,

      onDestinationSelected: (index) {
        if (widget.onNavigate != null) {
          widget.onNavigate!(index);
        }
      },

      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),

        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Bills',
        ),

        NavigationDestination(
          icon: Icon(Icons.insights_outlined),
          label: 'Insights',
        ),

        NavigationDestination(
          icon: Icon(Icons.smart_toy_outlined),
          label: 'Assistant',
        ),

        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }

  // Main dashboard layout
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      body: SafeArea(
        child: Column(
          children: [
            buildHeader(),

            const Divider(height: 1, color: border),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    buildGreeting(),

                    const SizedBox(height: 16),

                    buildPredictionCard(),

                    const SizedBox(height: 12),

                    buildComparisonCards(),

                    const SizedBox(height: 12),

                    buildConsumptionChart(),

                    const SizedBox(height: 12),

                    buildBudgetCard(),

                    const SizedBox(height: 12),

                    buildActionButtons(
                      onPressed: widget.onNavigate != null
                          ? () => widget.onNavigate!(1)
                          : null,
                    ),

                    const SizedBox(height: 18),

                    buildRecentAlerts(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: widget.showBottomNav ? buildBottomNavigation() : null,
    );
  }
}
