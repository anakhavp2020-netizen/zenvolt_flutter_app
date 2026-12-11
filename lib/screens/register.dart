import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback? onBackToLogin;
  final VoidCallback? onRegisterSuccess;

  const RegisterScreen({super.key, this.onBackToLogin, this.onRegisterSuccess});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _showPassword = false;
  bool _showConfirmPassword = false;

  static const Color gold = Color(0xFFF5C842);
  static const Color coral = Color(0xFFE94B55);
  static const Color charcoal = Color(0xFF292638);
  static const Color cream = Color(0xFFF7F4EA);
  static const Color lavender = Color(0xFFB9A0CE);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get background => isDark ? charcoal : cream;
  Color get cardColor => isDark ? const Color(0xFF393447) : Colors.white;
  Color get textColor => isDark ? Colors.white : charcoal;
  Color get inputColor => isDark ? const Color(0xFF292638) : cream;
  Color get borderColor => isDark ? Colors.white24 : const Color(0xFFE2DFD2);

  void _register() {
    if (_formKey.currentState!.validate()) {
      FocusScope.of(context).unfocus();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Registration details submitted!')),
      );

      widget.onRegisterSuccess?.call();
    }
  }

  Widget _buildInput({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool isPassword = false,
    bool isConfirmPassword = false,
  }) {
    bool obscureText = isPassword
        ? !_showPassword
        : isConfirmPassword
        ? !_showConfirmPassword
        : false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: TextStyle(color: textColor, fontSize: 15),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: isDark ? Colors.white54 : const Color(0xFF77727F),
              fontSize: 14,
            ),
            prefixIcon: Icon(
              icon,
              color: isDark ? lavender : const Color(0xFF77727F),
              size: 21,
            ),
            suffixIcon: isPassword || isConfirmPassword
                ? IconButton(
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      color: textColor.withValues(alpha: 0.65),
                    ),
                    onPressed: () {
                      setState(() {
                        if (isPassword) {
                          _showPassword = !_showPassword;
                        } else {
                          _showConfirmPassword = !_showConfirmPassword;
                        }
                      });
                    },
                  )
                : null,
            filled: true,
            fillColor: inputColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 19,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: gold, width: 1.8),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: coral),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: coral),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your ${label.toLowerCase()}';
            }

            if (label == 'Email Address' &&
                !RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())) {
              return 'Enter a valid email address';
            }

            if (label == 'Phone Number' &&
                value.replaceAll(RegExp(r'\D'), '').length != 10) {
              return 'Enter a valid 10-digit phone number';
            }

            if (isPassword && value.length < 8) {
              return 'Password must contain at least 8 characters';
            }

            if (isConfirmPassword && value != _passwordController.text) {
              return 'Passwords do not match';
            }

            return null;
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed:
                        widget.onBackToLogin ?? () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back, color: textColor),
                    label: Text('Back', style: TextStyle(color: textColor)),
                  ),
                  IconButton(
                    onPressed: () {
                      // Theme is controlled by the parent app.
                    },
                    icon: Icon(
                      isDark
                          ? Icons.dark_mode_outlined
                          : Icons.light_mode_outlined,
                      color: textColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 55),

              // Heading and logo
              Row(
                children: [
                  Container(
                    height: 70,
                    width: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: charcoal,
                      border: Border.all(color: gold, width: 4),
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(Icons.bolt, color: gold, size: 39),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            height: 10,
                            width: 10,
                            decoration: const BoxDecoration(
                              color: coral,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 17),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Set up your household energy profile',
                          style: TextStyle(
                            fontSize: 13,
                            color: textColor.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Registration form
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(27),
                  border: Border.all(color: borderColor),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _buildInput(
                        label: 'Full Name',
                        hint: 'e.g. Aarav Sharma',
                        controller: _nameController,
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 21),

                      _buildInput(
                        label: 'Email Address',
                        hint: 'aarav.sharma@email.com',
                        controller: _emailController,
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 21),

                      _buildInput(
                        label: 'Phone Number',
                        hint: '+91 98201 44120',
                        controller: _phoneController,
                        icon: Icons.call_outlined,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 21),

                      _buildInput(
                        label: 'Password',
                        hint: 'Minimum 8 characters',
                        controller: _passwordController,
                        icon: Icons.lock_outline,
                        isPassword: true,
                      ),

                      const SizedBox(height: 21),

                      _buildInput(
                        label: 'Confirm Password',
                        hint: 'Re-enter password',
                        controller: _confirmPasswordController,
                        icon: Icons.verified_user_outlined,
                        isConfirmPassword: true,
                      ),

                      const SizedBox(height: 28),

                      // Create account button
                      SizedBox(
                        width: double.infinity,
                        height: 62,
                        child: ElevatedButton(
                          onPressed: _register,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: gold,
                            foregroundColor: charcoal,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(19),
                            ),
                          ),
                          child: const Text(
                            'Create Account',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Login navigation
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account? ',
                            style: TextStyle(
                              color: textColor.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                          ),
                          GestureDetector(
                            onTap:
                                widget.onBackToLogin ??
                                () => Navigator.pop(context),
                            child: const Text(
                              'Log In',
                              style: TextStyle(
                                color: coral,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Center(
                child: Text(
                  'SMART ENERGY AI  •  ZENVOLT',
                  style: TextStyle(
                    color: textColor.withValues(alpha: 0.45),
                    fontSize: 10,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
