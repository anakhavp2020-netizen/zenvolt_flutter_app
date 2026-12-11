import 'package:flutter/material.dart';
import 'package:zenvolt_flutter_app/login/login.dart';
import 'package:zenvolt_flutter_app/screens/assistant_screen.dart';
import 'package:zenvolt_flutter_app/screens/bills_screen.dart';
import 'package:zenvolt_flutter_app/screens/home_screen.dart';
import 'package:zenvolt_flutter_app/screens/insights_screen.dart';
import 'package:zenvolt_flutter_app/screens/profile_screen.dart';
import 'package:zenvolt_flutter_app/screens/reset_password.dart';

class MainShell extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userPhone;
  final String userId;
  final String electricityProvider;
  final int initialIndex;
  final VoidCallback? onLogout;

  const MainShell({
    super.key,
    this.userName = 'Aarav Sharma',
    this.userEmail = 'aarav.sharma@email.com',
    this.userPhone = '+91 98201 44120',
    this.userId = 'ZV-MN-4092',
    this.electricityProvider = 'KSEB',
    this.initialIndex = 0,
    this.onLogout,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _ApplianceItem {
  final String name;
  final String subtitle;
  final double dailyKwh;
  final IconData icon;
  bool isOn;

  _ApplianceItem({
    required this.name,
    required this.subtitle,
    required this.dailyKwh,
    required this.icon,
    this.isOn = true,
  });
}

class _MainShellState extends State<MainShell> {
  static const Color cream = Color(0xFFF5F2E8);
  static const Color yellow = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);

  late int _currentIndex = widget.initialIndex.clamp(0, 4);

  final List<_ApplianceItem> _appliances = [
    _ApplianceItem(
      name: 'Bedroom Split AC',
      subtitle: 'Peak load 7 PM – 11 PM',
      dailyKwh: 6.4,
      icon: Icons.ac_unit_rounded,
      isOn: true,
    ),
    _ApplianceItem(
      name: 'Refrigerator',
      subtitle: '24h Eco Inverter mode',
      dailyKwh: 2.1,
      icon: Icons.kitchen_outlined,
      isOn: true,
    ),
    _ApplianceItem(
      name: 'Water Heater',
      subtitle: 'Morning 6 AM – 7 AM',
      dailyKwh: 2.8,
      icon: Icons.water_drop_outlined,
      isOn: false,
    ),
    _ApplianceItem(
      name: 'Washing Machine',
      subtitle: 'Smart cycle',
      dailyKwh: 1.5,
      icon: Icons.local_laundry_service_outlined,
      isOn: false,
    ),
    _ApplianceItem(
      name: 'Home Office & Lights',
      subtitle: 'Standby plugs monitored',
      dailyKwh: 1.4,
      icon: Icons.lightbulb_outline,
      isOn: true,
    ),
  ];

  void _onTabSelected(int index) {
    if (index < 0 || index > 4 || index == _currentIndex) return;
    setState(() {
      _currentIndex = index;
    });
  }

  void _openAppliancesSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: cream,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final activeKwh = _appliances
                .where((item) => item.isOn)
                .fold<double>(0, (sum, item) => sum + item.dailyKwh);

            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Connected Appliances',
                                style: TextStyle(
                                  color: charcoal,
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 3),
                              Text(
                                'Toggle idle devices to save standby power',
                                style: TextStyle(fontSize: 11, color: muted),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEDB5),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            '${activeKwh.toStringAsFixed(1)} kWh/day',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: charcoal,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    ..._appliances.map((item) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: border),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 19,
                              backgroundColor: item.isOn
                                  ? const Color(0xFFFFEDB5)
                                  : cream,
                              child: Icon(
                                item.icon,
                                size: 20,
                                color: charcoal,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: charcoal,
                                    ),
                                  ),
                                  Text(
                                    '${item.subtitle} · ${item.dailyKwh} kWh',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Switch(
                              value: item.isOn,
                              activeThumbColor: yellow,
                              onChanged: (value) {
                                setSheetState(() {
                                  item.isOn = value;
                                });
                                setState(() {});
                              },
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _openResetPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (routeContext) => ResetPasswordScreen(
          onPasswordReset: () {
            Navigator.pop(routeContext);
          },
        ),
      ),
    );
  }

  void _handleLogout() {
    if (widget.onLogout != null) {
      widget.onLogout!();
      return;
    }
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        userName: widget.userName,
        userId: widget.userId,
        showBottomNav: false,
        onNavigate: _onTabSelected,
        onOpenAppliances: _openAppliancesSheet,
      ),
      BillsScreen(
        userId: widget.userId,
        electricityProvider: widget.electricityProvider,
        showBottomNav: false,
        onNavigate: _onTabSelected,
      ),
      InsightsScreen(showBottomNav: false, onNavigate: _onTabSelected),
      AssistantScreen(showBottomNav: false, onNavigate: _onTabSelected),
      ProfileScreen(
        userName: widget.userName,
        userEmail: widget.userEmail,
        userPhone: widget.userPhone,
        userId: widget.userId,
        showBottomNav: false,
        onNavigationSelected: _onTabSelected,
        onManageAppliances: _openAppliancesSheet,
        onMonthlyReports: () => _onTabSelected(2),
        onChangePassword: _openResetPassword,
        onLogout: _handleLogout,
      ),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: border)),
        ),
        child: NavigationBar(
          height: 66,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFFFEDB5),
          selectedIndex: _currentIndex,
          onDestinationSelected: _onTabSelected,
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
              selectedIcon: Icon(Icons.insights_rounded),
              label: 'Insights',
            ),
            NavigationDestination(
              icon: Icon(Icons.smart_toy_outlined),
              selectedIcon: Icon(Icons.smart_toy),
              label: 'Assistant',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
