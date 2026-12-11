import 'package:flutter/material.dart';

class _ChatMessage {
  final String text;
  final bool isUser;
  final String time;

  const _ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

class AssistantScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigate;
  final bool showBottomNav;

  const AssistantScreen({
    super.key,
    this.onNavigate,
    this.showBottomNav = true,
  });

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  static const Color cream = Color(0xFFF5F2E8);
  static const Color yellow = Color(0xFFF5C842);
  static const Color charcoal = Color(0xFF292638);
  static const Color lavender = Color(0xFFB9A0CE);
  static const Color muted = Color(0xFF77727F);
  static const Color border = Color(0xFFE8E3D8);

  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<String> _quickPrompts = const [
    'Why is my bill higher?',
    'How to cut AC usage?',
    'Peak hours tip',
    'Saving goal status',
  ];

  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text:
          'Hi! I am ZenVolt AI. Based on your recent usage (284 kWh in Feb '
          'and a 18.2 kWh AC spike on Thursday), I can help you lower your '
          'next electricity bill. What would you like to check?',
      isUser: false,
      time: 'Now',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String _formatTime() {
    final now = DateTime.now();
    final hour = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  String _generateReply(String prompt) {
    final lower = prompt.toLowerCase();

    if (lower.contains('higher') || lower.contains('bill')) {
      return 'Your estimated next bill is ₹2,480 (+13.2% vs Feb’s ₹2,190). '
          'The main driver is evening cooling between 7 PM and 11 PM, where '
          'usage peaked at 18.2 kWh on Thursday.';
    }
    if (lower.contains('ac') || lower.contains('cool')) {
      return 'Raising your AC temperature from 22°C to 24°C and using sleep '
          'mode after 11 PM can reduce cooling draw by 15–18% (~₹320/month).';
    }
    if (lower.contains('peak') || lower.contains('hour')) {
      return 'Your peak consumption window is 7 PM – 11 PM. Shifting heavy '
          'loads like the washing machine or water heater to mornings can '
          'smooth daily spikes.';
    }
    if (lower.contains('goal') || lower.contains('saving')) {
      return 'You are at 82% of your standby saving goal—14 kWh saved so far '
          'this month by switching off idle plugs. Keep your monthly spend '
          'under ₹2,600 to hit your target!';
    }
    return 'I analyzed your recent readings: average daily use is 14.2 kWh/day '
        'at ~₹7.95/unit. Check the Insights tab for your April ML forecast or '
        'ask me about specific appliances.';
  }

  void _sendMessage([String? presetText]) {
    final text = (presetText ?? _messageController.text).trim();
    if (text.isEmpty) return;

    if (presetText == null) {
      _messageController.clear();
    }

    final time = _formatTime();
    setState(() {
      _messages.add(_ChatMessage(text: text, isUser: true, time: time));
      _messages.add(
        _ChatMessage(text: _generateReply(text), isUser: false, time: time),
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: charcoal,
              shape: BoxShape.circle,
              border: Border.all(color: yellow, width: 2),
            ),
            child: const Icon(Icons.smart_toy_outlined, color: yellow, size: 22),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Energy Assistant',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: charcoal,
                  ),
                ),
                Text(
                  'Smart Energy Coach · Online',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEDB5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.auto_awesome, size: 13, color: charcoal),
                SizedBox(width: 4),
                Text(
                  'ZenVolt AI',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: charcoal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickPrompts() {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _quickPrompts.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final prompt = _quickPrompts[index];
          return ActionChip(
            label: Text(
              prompt,
              style: const TextStyle(fontSize: 11, color: charcoal),
            ),
            backgroundColor: Colors.white,
            side: const BorderSide(color: border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            onPressed: () => _sendMessage(prompt),
          );
        },
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    final isUser = message.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(13),
        constraints: const BoxConstraints(maxWidth: 310),
        decoration: BoxDecoration(
          color: isUser ? charcoal : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          border: isUser ? null : Border.all(color: border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser)
              const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.bolt_rounded, size: 14, color: yellow),
                    SizedBox(width: 4),
                    Text(
                      'ZenVolt AI',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: lavender,
                      ),
                    ),
                  ],
                ),
              ),
            Text(
              message.text,
              style: TextStyle(
                fontSize: 13,
                height: 1.45,
                color: isUser ? Colors.white : charcoal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              message.time,
              style: TextStyle(
                fontSize: 9,
                color: isUser ? Colors.white60 : muted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
              style: const TextStyle(fontSize: 13, color: charcoal),
              decoration: InputDecoration(
                hintText: 'Ask about your electricity usage...',
                hintStyle: const TextStyle(fontSize: 12, color: muted),
                filled: true,
                fillColor: cream,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 11,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: yellow, width: 1.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: const BoxDecoration(
              color: yellow,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => _sendMessage(),
              icon: const Icon(Icons.send_rounded, color: charcoal, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return NavigationBar(
      height: 66,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFFFEDB5),
      selectedIndex: 3,
      onDestinationSelected: (index) {
        if (index == 3) return;
        widget.onNavigate?.call(index);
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const Divider(height: 1, color: border),
            const SizedBox(height: 10),
            _buildQuickPrompts(),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount: _messages.length,
                itemBuilder: (context, index) =>
                    _buildMessageBubble(_messages[index]),
              ),
            ),
            _buildInputBar(),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav ? _buildBottomNavigation() : null,
    );
  }
}
