import 'package:flutter/material.dart';
import 'dart:ui';

class SpecialistPage extends StatefulWidget {
  const SpecialistPage({super.key, required this.t, required this.lang});
  final String Function(String) t;
  final String lang;

  @override
  State<SpecialistPage> createState() => _SpecialistPageState();
}

class _SpecialistPageState extends State<SpecialistPage> {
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
          _buildBackgroundWatermark(isDark, screenWidth, isRtl),

          _buildDecorOrb(Alignment(isRtl ? (isMobile ? 0 : 0.8) : (isMobile ? 0 : -0.8), -0.7), Colors.blue.withOpacity(0.12), isMobile ? 250 : 400),
          _buildDecorOrb(Alignment(isRtl ? -0.8 : 0.8, 0.7), Colors.purple.withOpacity(0.12), isMobile ? 300 : 500),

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
        _buildHeader(isDark, screenWidth, isRtl),
        const SizedBox(height: 20),
        SizedBox(
          height: 250,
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
            _buildHeader(isDark, screenWidth, isRtl),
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
    return [
      _buildGlassSpecCard(widget.t('spec_flutter_title'), widget.t('spec_flutter_desc'), Icons.phone_iphone, Colors.blue, isDark, "95%", isMobile, isRtl),
      _buildGlassSpecCard(widget.t('spec_python_title'), widget.t('spec_python_desc'), Icons.code, Colors.greenAccent, isDark, "95%", isMobile, isRtl),
      _buildGlassSpecCard(widget.t('spec_3d_title'), widget.t('spec_3d_desc'), Icons.view_in_ar, Colors.orange, isDark, "75%", isMobile, isRtl),
      _buildGlassSpecCard(widget.t('spec_bot_title'), widget.t('spec_bot_desc'), Icons.smart_toy, Colors.indigoAccent, isDark, "90%", isMobile, isRtl),
      _buildGlassSpecCard(widget.t('spec_uiux_title'), widget.t('spec_uiux_desc'), Icons.palette, Colors.pinkAccent, isDark, "95%", isMobile, isRtl),
    ];
  }

  Widget _buildHeader(bool isDark, double width, bool isRtl) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.blue.withOpacity(0.1),
          ),
          child: Text(widget.t('spec_badge'),
              style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 3)),
        ),
        const SizedBox(height: 15),
        Text(
          widget.t('spec_title'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: (width * 0.08).clamp(32, 54),
            fontWeight: FontWeight.w900,
            letterSpacing: isRtl ? 0 : -2,
            color: isDark ? Colors.white : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildGlassSpecCard(String title, String desc, IconData icon, Color accentColor, bool isDark, String level, bool isMobile, bool isRtl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: isMobile ? 300 : 320,
          height: 190,
          padding: const EdgeInsets.all(25),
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
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: accentColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: Icon(icon, color: accentColor, size: 22),
                  ),
                  Text(level, style: TextStyle(color: accentColor, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: isRtl ? TextAlign.right : TextAlign.left,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                desc,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: isRtl ? TextAlign.right : TextAlign.left,
                style: const TextStyle(fontSize: 12, color: Colors.grey, height: 1.4),
              ),
              const Spacer(),
              _buildProgressBar(accentColor, level, isRtl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar(Color color, String level, bool isRtl) {
    return Container(
      width: double.infinity,
      height: 4,
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
      child: FractionallySizedBox(
        alignment: isRtl ? Alignment.centerRight : Alignment.centerLeft,
        widthFactor: double.parse(level.replaceAll('%', '')) / 100,
        child: Container(
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 4)]
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundWatermark(bool isDark, double width, bool isRtl) {
    return Positioned(
      left: isRtl ? null : -30,
      right: isRtl ? -30 : null,
      bottom: -30,
      child: Opacity(
        opacity: 0.03,
        child: Text(widget.t('spec_watermark'),
            style: TextStyle(
                fontSize: (width * 0.22).clamp(120, 280),
                fontWeight: FontWeight.w900,
                color: isDark ? Colors.white : Colors.black
            )),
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