import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key, required this.t, required this.lang});
  final String Function(String) t;
  final String lang;

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  late PageController _pageController;
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.8)
      ..addListener(() {
        setState(() {
          _currentPage = _pageController.page!;
        });
      });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        debugPrint("Could not launch $urlString");
      }
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 850;
    final bool isRtl = widget.lang == 'ku';

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF030712) : Colors.white,
      ),
      child: Stack(
        children: [
          Positioned(
            left: isRtl ? null : -20,
            right: isRtl ? -20 : null,
            top: 20,
            child: Opacity(
              opacity: 0.03,
              child: Text(
                widget.t('contact_watermark'),
                style: TextStyle(
                  fontSize: (screenWidth * 0.2).clamp(100, 220),
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : Colors.black,
                  letterSpacing: isRtl ? 0 : -10,
                ),
              ),
            ),
          ),

          _buildDecorOrb(Alignment(isRtl ? 0.8 : -0.8, 0.6), Colors.blue.withOpacity(0.12), isMobile ? 250 : 400),
          _buildDecorOrb(Alignment(isRtl ? -0.8 : 0.8, -0.6), Colors.purple.withOpacity(0.12), isMobile ? 300 : 350),

          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: isMobile
                    ? _buildMobileLayout(screenWidth, isDark, isRtl)
                    : _buildDesktopLayout(screenWidth, isDark, isRtl),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(double screenWidth, bool isDark, bool isRtl) {
    final cards = _generateCards(isDark, true, isRtl);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildHeader(screenWidth, isDark, isRtl, true),
        const SizedBox(height: 20),
        SizedBox(
          height: 450,
          child: PageView.builder(
            controller: _pageController,
            itemCount: cards.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              double relativePosition = index - _currentPage;
              double scale = (1 - (relativePosition.abs() * 0.15)).clamp(0.8, 1.0);
              double opacity = (1 - (relativePosition.abs() * 0.4)).clamp(0.6, 1.0);

              return Transform.scale(
                scale: scale,
                child: Opacity(
                  opacity: opacity,
                  child: Center(child: cards[index]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        _buildMotto(isDark, isRtl, true),
      ],
    );
  }

  Widget _buildDesktopLayout(double screenWidth, bool isDark, bool isRtl) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: screenWidth > 1200 ? 1100 : screenWidth),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(screenWidth, isDark, isRtl, false),
            const SizedBox(height: 60),
            Wrap(
              spacing: 25,
              runSpacing: 25,
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              alignment: WrapAlignment.center,
              children: _generateCards(isDark, false, isRtl),
            ),
            const SizedBox(height: 80),
            _buildMotto(isDark, isRtl, false),
          ],
        ),
      ),
    );
  }

  List<Widget> _generateCards(bool isDark, bool isMobile, bool isRtl) {
    final List<Map<String, dynamic>> items = [
      {"p": "Instagram", "h": "@__aland__dana__", "l": widget.t('contact_insta_label'), "i": Icons.camera_alt, "c": Colors.pinkAccent, "u": "https://www.instagram.com/__aland__dana__"},
      {"p": "Threads", "h": "__aland__dana__", "l": widget.t('contact_threads_label'), "i": Icons.alternate_email_outlined, "c": Colors.lightGreenAccent, "u": "https://www.threads.com/@__aland__dana__"},
      {"p": "Telegram", "h": "Aland Dana", "l": widget.t('contact_tele_label'), "i": Icons.send, "c": Colors.blue, "u": "https://t.me/KORTIFEX101"},
      {"p": "GitHub", "h": "aland-dana", "l": widget.t('contact_github_label'), "i": Icons.code, "c": Colors.purpleAccent, "u": "https://github.com/AlandDana"},
      {"p": "Email", "h": "contact@aland.dev", "l": widget.t('contact_email_label'), "i": Icons.email_outlined, "c": Colors.tealAccent, "u": "mailto:alanddananoori@gmail.com"},
      {"p": "Location", "h": widget.t('contact_loc_val'), "l": widget.t('contact_loc_label'), "i": Icons.location_on, "c": Colors.redAccent, "u": "http://google.com/maps"},
    ];

    return items.map((item) => _buildAdvancedContactCard(
        item['p'], item['h'], item['l'], item['i'], item['c'], isDark, isMobile, item['u'], isRtl
    )).toList();
  }

  Widget _buildAdvancedContactCard(String platform, String handle, String label, IconData icon, Color color, bool isDark, bool isMobile, String url, bool isRtl) {
    return InkWell(
      onTap: () => _launchURL(url),
      borderRadius: BorderRadius.circular(32),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: isMobile ? 280 : 300,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05), width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: color.withOpacity(0.1)),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(height: 20),
                Text(platform, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text(handle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, letterSpacing: -0.5)),
                const SizedBox(height: 8),
                Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: color.withOpacity(0.8))),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), color: color.withOpacity(0.05), border: Border.all(color: color.withOpacity(0.3))),
                  child: Text(widget.t('contact_button'), style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double width, bool isDark, bool isRtl, bool isMobile) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.blue.withOpacity(0.1)),
          child: Text(widget.t('contact_badge'), style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 3)),
        ),
        const SizedBox(height: 15),
        Text(
          widget.t('contact_title'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: isMobile ? 36 : (width * 0.08).clamp(32, 54),
            fontWeight: FontWeight.w900,
            letterSpacing: isRtl ? 0 : -2,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildMotto(bool isDark, bool isRtl, bool isMobile) {
    return Opacity(
      opacity: 0.5,
      child: Text(
        widget.t('contact_motto'),
        textAlign: TextAlign.center,
        style: TextStyle(
          letterSpacing: isRtl ? 0 : 2,
          fontSize: isMobile ? 10 : 12,
          fontWeight: FontWeight.bold,
          color: isDark ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget _buildDecorOrb(Alignment alignment, Color color, double size) {
    return Align(alignment: alignment, child: Container(width: size, height: size, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [color, color.withOpacity(0)]))));
  }
}