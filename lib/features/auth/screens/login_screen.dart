import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  AnimationController? _animController;
  Animation<double>? _fadeIn;
  Animation<Offset>? _slideUp;

  // Design tokens
  static const Color _bg = Color(0xFF0D0F14);
  static const Color _surface = Color(0xFF161A22);
  static const Color _accent = Color(0xFF00D4AA);
  static const Color _accentDim = Color(0x2600D4AA);
  static const Color _textPrimary = Color(0xFFF0F2F5);
  static const Color _textSecondary = Color(0xFF6B7280);
  static const Color _border = Color(0xFF252B35);
  static const Color _inputBg = Color(0xFF1C2130);

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeIn = CurvedAnimation(parent: _animController!, curve: Curves.easeOut);
    _slideUp = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animController!, curve: Curves.easeOut));
    _animController!.forward();
  }

  @override
  void dispose() {
    _animController?.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter credentials")),
      );
      return;
    }

    setState(() => _isLoading = true);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() => _isLoading = false);

      String email = _emailController.text.toLowerCase();

      if (email.contains("admin")) {
        Navigator.pushReplacementNamed(context, '/admin');
      } else if (email.contains("guard")) {
        Navigator.pushReplacementNamed(context, '/guard');
      } else {
        Navigator.pushReplacementNamed(context, '/resident');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          // Background geometric decoration
          Positioned(
            top: -80,
            right: -80,
            child: _GlowCircle(color: _accent.withOpacity(0.06), size: 320),
          ),
          Positioned(
            bottom: -60,
            left: -60,
            child: _GlowCircle(color: _accent.withOpacity(0.04), size: 240),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: FadeTransition(
                  opacity: _fadeIn ?? const AlwaysStoppedAnimation(1.0),
                  child: SlideTransition(
                    position: _slideUp ?? const AlwaysStoppedAnimation(Offset.zero),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Logo & Brand ──────────────────────────────
                        Center(
                          child: Column(
                            children: [
                              _ShieldIcon(),
                              const SizedBox(height: 16),
                              const Text(
                                "GUARDIFY",
                                style: TextStyle(
                                  fontFamily: 'Courier',
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: _textPrimary,
                                  letterSpacing: 6,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _accentDim,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  "SOCIETY VISITOR MANAGEMENT",
                                  style: TextStyle(
                                    fontSize: 9,
                                    color: _accent,
                                    letterSpacing: 2.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 48),

                        // ── Card ──────────────────────────────────────
                        Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: _surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: _border, width: 1),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 40,
                                offset: const Offset(0, 16),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                "Welcome back",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: _textPrimary,
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "Sign in to access your dashboard",
                                style: TextStyle(
                                  fontSize: 13,
                                  color: _textSecondary,
                                ),
                              ),

                              const SizedBox(height: 28),

                              // Email field
                              _FieldLabel(label: "Email / Phone"),
                              const SizedBox(height: 8),
                              _InputField(
                                controller: _emailController,
                                hint: "you@society.com",
                                prefixIcon: Icons.alternate_email_rounded,
                              ),

                              const SizedBox(height: 20),

                              // Password field
                              _FieldLabel(label: "Password"),
                              const SizedBox(height: 8),
                              _InputField(
                                controller: _passwordController,
                                hint: "••••••••",
                                prefixIcon: Icons.lock_outline_rounded,
                                obscure: _obscurePassword,
                                suffix: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: _textSecondary,
                                    size: 18,
                                  ),
                                  onPressed: () => setState(
                                          () => _obscurePassword = !_obscurePassword),
                                ),
                              ),

                              const SizedBox(height: 12),

                              // Forgot password
                              Align(
                                alignment: Alignment.centerRight,
                                child: GestureDetector(
                                  onTap: () {},
                                  child: const Text(
                                    "Forgot password?",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: _accent,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 28),

                              // Login button
                              SizedBox(
                                width: double.infinity,
                                height: 52,
                                child: ElevatedButton(
                                  onPressed: _isLoading ? null : _login,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _accent,
                                    foregroundColor: const Color(0xFF0D0F14),
                                    disabledBackgroundColor:
                                    _accent.withOpacity(0.4),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: _isLoading
                                      ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Color(0xFF0D0F14),
                                      strokeWidth: 2.5,
                                    ),
                                  )
                                      : const Text(
                                    "Sign In",
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // ── Footer ────────────────────────────────────
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "New resident? ",
                                style: TextStyle(
                                    fontSize: 13, color: _textSecondary),
                              ),
                              GestureDetector(
                                onTap: () {},
                                child: const Text(
                                  "Request access",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: _accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Helper Widgets ────────────────────────────────────────────────────────────

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF9CA3AF),
        letterSpacing: 0.5,
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData prefixIcon;
  final bool obscure;
  final Widget? suffix;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.prefixIcon,
    this.obscure = false,
    this.suffix,
  });

  static const Color _inputBg = Color(0xFF1C2130);
  static const Color _accent = Color(0xFF00D4AA);
  static const Color _border = Color(0xFF252B35);
  static const Color _textSecondary = Color(0xFF6B7280);
  static const Color _textPrimary = Color(0xFFF0F2F5);

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: _textPrimary, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: _textSecondary, fontSize: 14),
        filled: true,
        fillColor: _inputBg,
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        prefixIcon: Icon(prefixIcon, color: _textSecondary, size: 18),
        suffixIcon: suffix,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _accent, width: 1.5),
        ),
      ),
    );
  }
}

class _ShieldIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: const Color(0xFF00D4AA1A),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF00D4AA40), width: 1.5),
      ),
      child: const Icon(
        Icons.shield_outlined,
        color: Color(0xFF00D4AA),
        size: 32,
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowCircle({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}