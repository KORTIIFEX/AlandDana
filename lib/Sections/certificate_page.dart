import 'package:flutter/material.dart';
import 'dart:ui';

class CertificatePage extends StatefulWidget {
  const CertificatePage({super.key, required this.t, required this.lang});
  final String Function(String) t;
  final String lang;

  @override
  State<CertificatePage> createState() => _CertificatePageState();
}

class _CertificatePageState extends State<CertificatePage> {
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
            right: isRtl ? null : -30,
            left: isRtl ? -30 : null,
            top: -30,
            child: Opacity(
              opacity: 0.03,
              child: Text(
                widget.t('cert_watermark'),
                style: TextStyle(
                  fontSize: (screenWidth * 0.22).clamp(120, 250),
                  fontWeight: FontWeight.w900,
                  color: isDark ? Colors.white : Colors.black,
                  letterSpacing: isRtl ? 0 : -10,
                ),
              ),
            ),
          ),

          _buildDecorOrb(Alignment(isRtl ? -0.7 : 0.7, -0.6), Colors.blue.withOpacity(0.12), isMobile ? 300 : 400),
          _buildDecorOrb(Alignment(isRtl ? 0.7 : -0.7, 0.6), Colors.purple.withOpacity(0.12), isMobile ? 350 : 450),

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
        _buildHeader(screenWidth, isRtl, isDark),
        const SizedBox(height: 30),
        SizedBox(
          height: 280,
          child: PageView.builder(
            controller: _pageController,
            itemCount: cards.length,
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              double relativePosition = index - _currentPage;
              double scale = (1 - (relativePosition.abs() * 0.12)).clamp(0.8, 1.0);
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
            _buildHeader(screenWidth, isRtl, isDark),
            const SizedBox(height: 60),
            Wrap(
              spacing: 25,
              runSpacing: 25,
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              alignment: WrapAlignment.center,
              children: _generateCards(isDark, false, isRtl),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _generateCards(bool isDark, bool isMobile, bool isRtl) {
    final t = widget.t;
    return [
      _buildAdvancedCertCard(t('cert_mobile_title'), t('cert_mobile_issuer'), "2022", Icons.terminal, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_db_title'), t('cert_db_issuer'), "2022", Icons.token, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_lang_title'), t('cert_lang_issuer'), "2022", Icons.flutter_dash, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_linux_prof_title'), t('cert_linux_prof_issuer'), "2021", Icons.psychology, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_ndg_linux_title'), t('cert_ndg_linux_issuer'), "2021", Icons.psychology, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_cyber_global_title'), t('cert_cyber_global_issuer'), "2021", Icons.psychology, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_cyber_ess_title'), t('cert_cyber_ess_issuer'), "2021", Icons.psychology, isDark, isMobile, isRtl),
      _buildAdvancedCertCard(t('cert_iot_title'), t('cert_iot_issuer'), "2021", Icons.psychology, isDark, isMobile, isRtl),
    ];
  }

  Widget _buildHeader(double screenWidth, bool isRtl, bool isDark) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.amber.withOpacity(0.1),
          ),
          child: Text(widget.t('cert_badge'),
              style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 2)),
        ),
        const SizedBox(height: 15),
        Text(
          widget.t('cert_title'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: (screenWidth * 0.08).clamp(32, 54),
            fontWeight: FontWeight.w900,
            letterSpacing: isRtl ? 0 : -2,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildAdvancedCertCard(String name, String issuer, String year, IconData icon, bool isDark, bool isMobile, bool isRtl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: isMobile ? 300 : 320,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: isDark ? Colors.white.withOpacity(0.1) : Colors.black.withOpacity(0.05), width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Row(
                textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [Colors.amber.shade300, Colors.amber.shade600]),
                      boxShadow: [BoxShadow(color: Colors.amber.withOpacity(0.3), blurRadius: 10)],
                    ),
                    child: Icon(icon, color: Colors.white, size: 24),
                  ),
                  Text(year, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 25),
              Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: isRtl ? TextAlign.right : TextAlign.left,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: -0.5),
              ),
              const SizedBox(height: 8),
              Row(
                textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified, color: Colors.blue, size: 14),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      issuer,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, color: isDark ? Colors.grey : Colors.black54),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDecorOrb(Alignment alignment, Color color, double size) {
    return Align(
      alignment: alignment,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [color, color.withOpacity(0)])
        ),
      ),
    );
  }
}