import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  final String userName;
  final String userEmail;
  final String userPhone;
  final String userId;
  final VoidCallback? onLogout;
  final VoidCallback? onManageAppliances;
  final VoidCallback? onMonthlyReports;
  final VoidCallback? onChangePassword;
  final ValueChanged<int>? onNavigationSelected;
  final ValueChanged<bool>? onThemeChanged;
  final bool showBottomNav;

  const ProfileScreen({
    super.key,
    this.userName = 'Aarav Sharma',
    this.userEmail = 'aarav.sharma@email.com',
    this.userPhone = '+91 98201 44120',
    this.userId = 'ZV-MN-4092',
    this.onLogout,
    this.onManageAppliances,
    this.onMonthlyReports,
    this.onChangePassword,
    this.onNavigationSelected,
    this.onThemeChanged,
    this.showBottomNav = true,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color gold = Color(0xFFF5C842);
  static const Color coral = Color(0xFFE94B55);
  static const Color charcoal = Color(0xFF292638);
  static const Color cream = Color(0xFFF7F4EA);

  bool highUsageAlerts = true;
  bool aiSavingTips = true;

  late String userName = widget.userName;
  late String userEmail = widget.userEmail;
  String get userPhone => widget.userPhone;
  String get userId => widget.userId;

  Color get background => cream;
  Color get cardColor => Colors.white;
  Color get textColor => charcoal;
  Color get secondaryText => const Color(0xFF77727F);

  Color get borderColor => const Color(0xFFE5E1D8);

  void _showEditProfile() {
    final nameController = TextEditingController(text: userName);
    final emailController = TextEditingController(text: userEmail);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cardColor,
        title: Text('Edit Profile', style: TextStyle(color: textColor)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Full Name'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email Address'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final updatedName = nameController.text.trim();
              final updatedEmail = emailController.text.trim();
              setState(() {
                if (updatedName.isNotEmpty) userName = updatedName;
                if (updatedEmail.isNotEmpty) userEmail = updatedEmail;
              });
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Profile updated.')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cardColor,
        title: Text('Log Out?', style: TextStyle(color: textColor)),
        content: Text(
          'Are you sure you want to log out of ZenVolt?',
          style: TextStyle(color: secondaryText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              widget.onLogout?.call();
            },
            child: const Text('Log Out', style: TextStyle(color: coral)),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 2, top: 20, bottom: 10),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _settingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        child: Row(
          children: [
            Icon(
              icon,
              color: title == 'High-Usage Alerts'
                  ? coral
                  : title == 'AI Saving Tips'
                  ? Colors.teal
                  : textColor,
              size: 20,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(color: secondaryText, fontSize: 10),
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }

  Widget _toolTile({
    required IconData icon,
    required String title,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: textColor, size: 17),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: secondaryText, size: 18),
          ],
        ),
      ),
    );
  }

  Widget _bottomNavigation() {
    final items = [
      (Icons.home_outlined, 'Home'),
      (Icons.receipt_long_outlined, 'Bills'),
      (Icons.auto_graph, 'Insights'),
      (Icons.auto_awesome_outlined, 'Assistant'),
      (Icons.person, 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        border: Border(top: BorderSide(color: borderColor)),
      ),
      padding: const EdgeInsets.only(top: 7, bottom: 5),
      child: Row(
        children: List.generate(items.length, (index) {
          final selected = index == 4;

          return Expanded(
            child: InkWell(
              onTap: () {
                widget.onNavigationSelected?.call(index);
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? gold.withValues(alpha: 0.3)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Icon(
                      items[index].$1,
                      size: 19,
                      color: selected ? charcoal : secondaryText,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    items[index].$2,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: selected ? textColor : secondaryText,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Column(
          children: [
            // Top app bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: cardColor,
                border: Border(bottom: BorderSide(color: borderColor)),
              ),
              child: Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: charcoal,
                      shape: BoxShape.circle,
                      border: Border.all(color: gold, width: 2),
                    ),
                    child: const Icon(Icons.bolt, color: gold, size: 19),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Profile & Settings',
                          style: TextStyle(
                            color: textColor,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'ID: $userId',
                          style: TextStyle(color: secondaryText, fontSize: 9),
                        ),
                      ],
                    ),
                  ),

                  Stack(
                    children: [
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('No new notifications.'),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.notifications_none,
                          size: 21,
                          color: textColor,
                        ),
                      ),
                      Positioned(
                        right: 5,
                        top: 3,
                        child: Container(
                          height: 16,
                          width: 16,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: coral,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                height: 43,
                                width: 43,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: gold,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  userName
                                      .trim()
                                      .split(RegExp(r'\s+'))
                                      .where((p) => p.isNotEmpty)
                                      .take(2)
                                      .map((p) => p[0].toUpperCase())
                                      .join(),
                                  style: const TextStyle(
                                    color: charcoal,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      userName,
                                      style: TextStyle(
                                        color: textColor,
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Pune · MSEDCL Domestic',
                                      style: TextStyle(
                                        color: secondaryText,
                                        fontSize: 9,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: _showEditProfile,
                                style: TextButton.styleFrom(
                                  backgroundColor: gold.withValues(alpha: 0.3),
                                  minimumSize: const Size(45, 25),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text(
                                  'Edit',
                                  style: TextStyle(
                                    color: charcoal,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Divider(height: 20, color: borderColor),
                          Row(
                            children: [
                              Icon(
                                Icons.mail_outline,
                                size: 12,
                                color: secondaryText,
                              ),
                              const SizedBox(width: 7),
                              Text(
                                userEmail,
                                style: TextStyle(
                                  color: secondaryText,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 7),
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 12,
                                color: secondaryText,
                              ),
                              const SizedBox(width: 7),
                              Text(
                                userPhone,
                                style: TextStyle(
                                  color: secondaryText,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    _sectionTitle('Appearance & Alerts'),

                    // Appearance and alerts card
                    Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        children: [
                          Divider(height: 1, color: borderColor),
                          _settingTile(
                            icon: Icons.notifications_active_outlined,
                            title: 'High-Usage Alerts',
                            subtitle: 'Warn when daily kWh spikes',
                            trailing: Switch(
                              value: highUsageAlerts,
                              activeThumbColor: gold,
                              onChanged: (value) {
                                setState(() {
                                  highUsageAlerts = value;
                                });
                              },
                            ),
                          ),
                          Divider(height: 1, color: borderColor),
                          _settingTile(
                            icon: Icons.lightbulb_outline,
                            title: 'AI Saving Tips',
                            subtitle: 'Weekly appliance suggestions',
                            trailing: Switch(
                              value: aiSavingTips,
                              activeThumbColor: gold,
                              onChanged: (value) {
                                setState(() {
                                  aiSavingTips = value;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    _sectionTitle('Account & Energy Tools'),

                    // Account tools card
                    Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(color: borderColor),
                      ),
                      child: Column(
                        children: [
                          _toolTile(
                            icon: Icons.kitchen_outlined,
                            title: 'Manage Appliances',
                            onTap: widget.onManageAppliances,
                          ),
                          Divider(height: 1, color: borderColor),
                          _toolTile(
                            icon: Icons.analytics_outlined,
                            title: 'Monthly Energy Reports',
                            onTap: widget.onMonthlyReports,
                          ),
                          Divider(height: 1, color: borderColor),
                          _toolTile(
                            icon: Icons.lock_reset,
                            title: 'Change Password',
                            onTap: widget.onChangePassword,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Logout button
                    SizedBox(
                      width: double.infinity,
                      height: 43,
                      child: ElevatedButton.icon(
                        onPressed: _showLogoutDialog,
                        icon: const Icon(Icons.logout, size: 15),
                        label: const Text(
                          'Log Out',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: coral.withValues(alpha: 0.09),
                          foregroundColor: coral,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom navigation
            if (widget.showBottomNav) _bottomNavigation(),
          ],
        ),
      ),
    );
  }
}
