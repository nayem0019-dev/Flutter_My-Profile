import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

// ─── Root App ────────────────────────────────────────────────────────────────
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  void _toggleDarkMode() {
    setState(() => _isDarkMode = !_isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C3AE8),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C3AE8),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: ProfilePage(
        isDarkMode: _isDarkMode,
        onToggleDarkMode: _toggleDarkMode,
      ),
    );
  }
}

// ─── Profile Page ────────────────────────────────────────────────────────────
class ProfilePage extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleDarkMode;

  const ProfilePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  // Launch URLs
  Future<void> _launchURL(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not open $url'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    // ── Color Tokens ──────────────────────────────────────────────────────────
    const Color primaryPurple = Color(0xFF6C3AE8);
    final Color cardBg = isDarkMode ? const Color(0xFF1E1E2E) : Colors.white;
    final Color scaffoldBg =
        isDarkMode ? const Color(0xFF12121F) : const Color(0xFFF4F2FF);
    final Color textPrimary =
        isDarkMode ? Colors.white : const Color(0xFF1A1A2E);
    final Color textSecondary =
        isDarkMode ? Colors.white60 : const Color(0xFF666688);

    return Scaffold(
      backgroundColor: scaffoldBg,
      // ── AppBar ──────────────────────────────────────────────────────────────
      appBar: AppBar(
        elevation: 0,
        backgroundColor: primaryPurple,
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              color: Colors.white,
            ),
            onPressed: onToggleDarkMode,
            tooltip: 'Toggle Dark Mode',
          ),
        ],
      ),
      // ── FAB ─────────────────────────────────────────────────────────────────
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('👋 Feel free to connect with Nayem!'),
              backgroundColor: primaryPurple,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          );
        },
        backgroundColor: primaryPurple,
        icon: const Icon(Icons.connect_without_contact, color: Colors.white),
        label: const Text('Connect', style: TextStyle(color: Colors.white)),
      ),
      // ── Body ────────────────────────────────────────────────────────────────
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isTablet ? size.width * 0.15 : 16.0,
            vertical: 28.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ── Profile Hero Card ─────────────────────────────────────────
              _buildProfileCard(
                context,
                isTablet: isTablet,
                cardBg: cardBg,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
                primaryPurple: primaryPurple,
              ),

              const SizedBox(height: 20),

              // ── Section Label ─────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 12),
                child: Text(
                  'About Me',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              // ── Info Cards ────────────────────────────────────────────────
              _InfoCard(
                icon: Icons.location_on_rounded,
                iconColor: const Color(0xFF8B5CF6),
                iconBg: const Color(0xFFEDE9FE),
                label: 'Location',
                value: 'Dhaka, Nikunja 2\nBangladesh',
                cardBg: cardBg,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),

              const SizedBox(height: 12),

              _InfoCard(
                icon: Icons.school_rounded,
                iconColor: const Color(0xFF10B981),
                iconBg: const Color(0xFFD1FAE5),
                label: 'Education',
                value: 'BBA\nDhaka International University',
                cardBg: cardBg,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),

              const SizedBox(height: 12),

              _InfoCard(
                icon: Icons.code_rounded,
                iconColor: const Color(0xFF3B82F6),
                iconBg: const Color(0xFFDBEAFE),
                label: 'Skills',
                value: 'Flutter, Dart, Firebase',
                cardBg: cardBg,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
              ),

              const SizedBox(height: 28),

              // ── Connect Section ───────────────────────────────────────────
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Connect With Me',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _SocialButton(
                          icon: Icons.facebook_rounded,
                          label: 'Facebook',
                          color: const Color(0xFF1877F2),
                          bgColor: const Color(0xFFE7F0FD),
                          onTap: () => _launchURL(context,
                              'https://www.facebook.com/NayemDewan007/'),
                        ),
                        _SocialButton(
                          icon: Icons.hub_rounded,
                          label: 'GitHub',
                          color: isDarkMode
                              ? Colors.white
                              : const Color(0xFF24292E),
                          bgColor: isDarkMode
                              ? const Color(0xFF2D2D3A)
                              : const Color(0xFFF0F0F0),
                          onTap: () => _launchURL(
                              context, 'https://github.com/nayem0019-dev/'),
                        ),
                        _SocialButton(
                          icon: Icons.email_rounded,
                          label: 'Email',
                          color: const Color(0xFFEA4335),
                          bgColor: const Color(0xFFFDE8E7),
                          onTap: () =>
                              _launchURL(context, 'mailto:nayem0019@gmail.com'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 80), // bottom padding for FAB
            ],
          ),
        ),
      ),
    );
  }

  // ── Profile Hero Card Builder ───────────────────────────────────────────────
  Widget _buildProfileCard(
    BuildContext context, {
    required bool isTablet,
    required Color cardBg,
    required Color textPrimary,
    required Color textSecondary,
    required Color primaryPurple,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: primaryPurple.withValues(alpha: 0.15),
            blurRadius: 28,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar with gradient ring
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFF6C3AE8), Color(0xFFBB7BF5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: CircleAvatar(
              radius: isTablet ? 72 : 58,
              backgroundColor: Colors.grey.shade200,
              child: ClipOval(
                child: Image.asset(
                  'assets/profile.jpg',
                  fit: BoxFit.cover,
                  width: isTablet ? 144 : 116,
                  height: isTablet ? 144 : 116,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: primaryPurple.withValues(alpha: 0.2),
                      child: Icon(
                        Icons.person,
                        size: isTablet ? 72 : 58,
                        color: primaryPurple,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Name
          Text(
            'Nayem Dewan',
            style: TextStyle(
              fontSize: isTablet ? 30 : 26,
              fontWeight: FontWeight.w800,
              color: textPrimary,
              letterSpacing: 0.2,
            ),
          ),

          const SizedBox(height: 6),

          // Title badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: primaryPurple.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              'Flutter Beginner & Future App Developer',
              style: TextStyle(
                fontSize: 12.5,
                color: primaryPurple,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.2,
              ),
            ),
          ),

          const SizedBox(height: 14),

          // Bio
          Text(
            'I love building mobile apps with Flutter.\nLearning new things every day and\nenjoying the journey! 🚀',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              color: textSecondary,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Info Card Widget ────────────────────────────────────────────────────────
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String label;
  final String value;
  final Color cardBg;
  final Color textPrimary;
  final Color textSecondary;

  const _InfoCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.label,
    required this.value,
    required this.cardBg,
    required this.textPrimary,
    required this.textSecondary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon bubble
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 25),
          ),
          const SizedBox(width: 16),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: iconColor,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Social Button Widget ─────────────────────────────────────────────────────
class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            style: TextStyle(
              fontSize: 11.5,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
