import 'package:flutter/material.dart';
import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  int _currentStep = 1;
  String _selectedPlan = 'free';

  // Controllers
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final List<TextEditingController> _otpControllers = List.generate(5, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(5, (_) => FocusNode());

  String _selectedCountry = 'Bangladesh';
  final List<String> _countries = [
    'Bangladesh', 'United States', 'United Kingdom', 'India', 'Canada',
    'Australia', 'Germany', 'France', 'Japan', 'Nigeria', 'South Africa',
    'UAE', 'Brazil', 'Other'
  ];

  final Map<String, Map<String, String>> _plans = {
    'free': {'name': 'Free', 'desc': '3 Listings', 'price': 'FREE'},
    'basic': {'name': 'Basic', 'desc': '10 Listings', 'price': '\$15.00'},
    'pro': {'name': 'Pro', 'desc': '30 Listings', 'price': '\$45.00'},
    'premium': {'name': 'Premium', 'desc': '100 Listings', 'price': '\$95.00'},
  };

  void _goToStep(int step) {
    if (step > _currentStep) {
      if (_currentStep == 1) {
        if (_emailController.text.isEmpty || _phoneController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill in all fields.')),
          );
          return;
        }
      }
      if (_currentStep == 3) {
        if (_fullNameController.text.isEmpty || _passwordController.text.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Please fill in all fields.')),
          );
          return;
        }
      }
    }

    setState(() {
      _currentStep = step;
    });
  }

  void _resetAll() {
    _emailController.clear();
    _phoneController.clear();
    _fullNameController.clear();
    _passwordController.clear();
    for (var controller in _otpControllers) {
      controller.clear();
    }
    setState(() {
      _selectedPlan = 'free';
      _selectedCountry = 'Bangladesh';
      _currentStep = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE0F7FA),
              Color(0xFFF1F8E9),
              Color(0xFFE0F7FA),
            ],
            stops: [0.0, 0.5, 1.0],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            bool isMobile = constraints.maxWidth < 700;
            return Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      // Header
                      const Text(
                        'Kennyejis',
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontStyle: FontStyle.italic,
                          fontSize: 32,
                          color: Color(0xFFE53935),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'DELIVERING HIGH QUALITY...',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                          color: Color(0xFF37474F),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Main Card
                      Container(
                        constraints: const BoxConstraints(maxWidth: 960),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 32,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (!isMobile) _buildSidebar(),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isMobile ? 20 : 44,
                                    vertical: isMobile ? 32 : 48,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      if (isMobile) ...[
                                        _buildMobileStepIndicator(),
                                        const SizedBox(height: 24),
                                      ],
                                      _buildStepContent(),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      // Footer Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already registered? ',
                            style: TextStyle(fontSize: 14, color: Color(0xFF78909C)),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (context) => const LoginPage()),
                              );
                            },
                            child: const Text(
                              'Sign In',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF29B6F6),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A2332), Color(0xFF263244)],
        ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Global Advertiser Onboarding',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 32),
          _buildStepItem(1, 'Authentication'),
          _buildStepItem(2, 'Ad Plan Selection'),
          _buildStepItem(3, 'Identity Security'),
          _buildStepItem(4, 'SMS Verification'),
          _buildStepItem(5, 'Final Review'),
        ],
      ),
    );
  }

  Widget _buildStepItem(int step, String title) {
    bool isActive = _currentStep == step;
    bool isCompleted = _currentStep > step;
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: (isActive || isCompleted) ? null : const Color(0xFF37474F),
              gradient: (isActive || isCompleted)
                  ? const LinearGradient(colors: [Color(0xFF29B6F6), Color(0xFF00BCD4)])
                  : null,
              boxShadow: isActive
                  ? [BoxShadow(color: const Color(0xFF29B6F6).withOpacity(0.4), blurRadius: 12, offset: const Offset(0, 2))]
                  : null,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : Text(
                      '$step',
                      style: TextStyle(
                        color: (isActive || isCompleted) ? Colors.white : const Color(0xFF90A4AE),
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title.toUpperCase(),
              style: TextStyle(
                color: (isActive || isCompleted) ? Colors.white : const Color(0xFF90A4AE),
                fontSize: 12,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(5, (index) {
        int step = index + 1;
        bool isActive = _currentStep == step;
        bool isCompleted = _currentStep > step;
        return Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: (isActive || isCompleted) ? const Color(0xFF29B6F6) : Colors.grey[300],
          ),
          child: Center(
            child: isCompleted
                ? const Icon(Icons.check, color: Colors.white, size: 16)
                : Text(
                    '$step',
                    style: TextStyle(
                      color: (isActive || isCompleted) ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
          ),
        );
      }),
    );
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      case 4:
        return _buildStep4();
      case 5:
        return _buildStep5();
      default:
        return Container();
    }
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Create Your Account', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        const Text('Choose your preferred global authentication method.', style: TextStyle(fontSize: 14, color: Color(0xFF78909C))),
        const SizedBox(height: 32),
        _buildFieldLabel('EMAIL ADDRESS'),
        const SizedBox(height: 8),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(fontWeight: FontWeight.w600),
          decoration: _inputDecoration('Enter your email'),
        ),
        const SizedBox(height: 22),
        _buildFieldLabel('PHONE NUMBER'),
        const SizedBox(height: 8),
        TextField(
          controller: _phoneController,
          keyboardType: TextInputType.phone,
          style: const TextStyle(fontWeight: FontWeight.w600),
          decoration: _inputDecoration('Enter phone number (e.g. +8801717101415)'),
        ),
        const SizedBox(height: 40),
        _buildActionButton('START REGISTRATION', () => _goToStep(2)),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Select Global Plan', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        const Text('Choose the plan that fits your advertising needs.', style: TextStyle(fontSize: 14, color: Color(0xFF78909C))),
        const SizedBox(height: 32),
        ..._plans.entries.map((entry) {
          bool isSelected = _selectedPlan == entry.key;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onTap: () => setState(() => _selectedPlan = entry.key),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: isSelected ? const Color(0xFF29B6F6) : const Color(0xFFE8ECEF),
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isSelected ? [BoxShadow(color: const Color(0xFF29B6F6).withOpacity(0.1), blurRadius: 4)] : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: isSelected ? const Color(0xFF29B6F6) : const Color(0xFFCFD8DC), width: 2),
                        color: isSelected ? const Color(0xFF29B6F6) : Colors.transparent,
                      ),
                      child: isSelected ? const Center(child: Icon(Icons.circle, size: 8, color: Colors.white)) : null,
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entry.value['name']!, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E), letterSpacing: 1)),
                          Text(entry.value['desc']!, style: const TextStyle(fontSize: 12, color: Color(0xFF90A4AE), fontWeight: FontWeight.w600, letterSpacing: 1)),
                        ],
                      ),
                    ),
                    Text(entry.value['price']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
        const SizedBox(height: 40),
        Row(
          children: [
            Expanded(child: _buildSecondaryButton('BACK', () => _goToStep(1))),
            const SizedBox(width: 16),
            Expanded(child: _buildDarkButton('CONTINUE', () => _goToStep(3))),
          ],
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Identity & Security', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        const Text('Verify your identity for a secure experience.', style: TextStyle(fontSize: 14, color: Color(0xFF78909C))),
        const SizedBox(height: 32),
        _buildFieldLabel('FULL LEGAL NAME'),
        const SizedBox(height: 8),
        TextField(
          controller: _fullNameController,
          style: const TextStyle(fontWeight: FontWeight.w600),
          decoration: _inputDecoration('Enter your full legal name'),
        ),
        const SizedBox(height: 22),
        _buildFieldLabel('SECURE PASSWORD'),
        const SizedBox(height: 8),
        TextField(
          controller: _passwordController,
          obscureText: true,
          style: const TextStyle(fontWeight: FontWeight.w600),
          decoration: _inputDecoration('Create a secure password'),
        ),
        const SizedBox(height: 22),
        _buildFieldLabel('BUSINESS COUNTRY'),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F7FA),
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4)),
            border: Border(bottom: BorderSide(color: Colors.grey[300]!, width: 2)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCountry,
              isExpanded: true,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E)),
              onChanged: (val) => setState(() => _selectedCountry = val!),
              items: _countries.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            ),
          ),
        ),
        const SizedBox(height: 40),
        Row(
          children: [
            Expanded(child: _buildSecondaryButton('BACK', () => _goToStep(2))),
            const SizedBox(width: 16),
            Expanded(child: _buildActionButton('VERIFY PHONE', () => _goToStep(4))),
          ],
        ),
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Phone Verification', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        Text(
          _phoneController.text.isNotEmpty ? 'Code sent to ${_phoneController.text}.' : 'Code sent to your phone number.',
          style: const TextStyle(fontSize: 14, color: Color(0xFF78909C)),
        ),
        const SizedBox(height: 32),
        Center(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF1A1A2E), width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(5, (index) {
                return Container(
                  width: 44,
                  margin: EdgeInsets.only(right: index == 4 ? 0 : 12),
                  child: TextField(
                    controller: _otpControllers[index],
                    focusNode: _otpFocusNodes[index],
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: Color(0xFF29B6F6)),
                    decoration: const InputDecoration(
                      counterText: '',
                      border: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 2)),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF29B6F6), width: 2)),
                    ),
                    onChanged: (val) {
                      if (val.length == 1 && index < 4) {
                        _otpFocusNodes[index + 1].requestFocus();
                      }
                    },
                  ),
                );
              }),
            ),
          ),
        ),
        const SizedBox(height: 40),
        _buildActionButton('CONFIRM OTP CODE', () => _goToStep(5)),
      ],
    );
  }

  Widget _buildStep5() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Final Confirmation', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 6),
        const Text('Review your details before completing setup.', style: TextStyle(fontSize: 14, color: Color(0xFF78909C))),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(color: const Color(0xFFF5F7FA), borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              _buildReviewRow('Advertiser', _fullNameController.text.isEmpty ? '—' : _fullNameController.text),
              _buildReviewRow('Email', _emailController.text.isEmpty ? '—' : _emailController.text, isEmail: true),
              _buildReviewRow('Presence', _selectedCountry),
              _buildReviewRow('Plan', _plans[_selectedPlan]!['name']! + ' – ' + _plans[_selectedPlan]!['price']!),
            ],
          ),
        ),
        const SizedBox(height: 40),
        Center(
          child: Column(
            children: [
              SizedBox(
                width: 280,
                child: _buildActionButton('COMPLETE', () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('🎉 Registration Complete! Welcome to Kennyejis.')),
                  );
                }),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: _resetAll,
                child: const Text(
                  'RESET AND START OVER',
                  style: TextStyle(
                    color: Color(0xFFE53935),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewRow(String label, String value, {bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      child: Row(
        children: [
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1.5, color: Color(0xFF90A4AE))),
          const Spacer(),
          Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: isEmail ? const Color(0xFF29B6F6) : const Color(0xFF1A1A2E))),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.5, color: Color(0xFF90A4AE)));
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontWeight: FontWeight.normal, fontSize: 15),
      filled: true,
      fillColor: const Color(0xFFF5F7FA),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 2), borderRadius: BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4))),
      enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFE0E0E0), width: 2), borderRadius: BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4))),
      focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF29B6F6), width: 2), borderRadius: BorderRadius.only(topLeft: Radius.circular(4), topRight: Radius.circular(4))),
    );
  }

  Widget _buildActionButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF29B6F6), Color(0xFF00BCD4)]),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: const Color(0xFF29B6F6).withOpacity(0.35), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 2)),
      ),
    );
  }

  Widget _buildSecondaryButton(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFE0E0E0)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(text, style: const TextStyle(color: Color(0xFF90A4AE), fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 2)),
      ),
    );
  }

  Widget _buildDarkButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1A2332),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [BoxShadow(color: const Color(0xFF1A2332).withOpacity(0.25), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 2)),
      ),
    );
  }
}

