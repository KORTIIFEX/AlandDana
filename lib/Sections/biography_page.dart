import 'package:flutter/material.dart';
import 'dart:ui';

class BiographyPage extends StatelessWidget {
  const BiographyPage({super.key, required this.t, required this.lang});
  final String Function(String) t;
  final String lang;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 900;
    final bool isRtl = lang == 'ku';

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF030712) : Colors.white,
      ),
      child: Stack(
        children: [
          Positioned(
            right: isRtl ? null : (isMobile ? -50 : -20),
            left: isRtl ? (isMobile ? -50 : -20) : null,
            bottom: 20,
            child: RotatedBox(
              quarterTurns: isRtl ? 3 : 1,
              child: Opacity(
                opacity: 0.03,
                child: Text(
                  t('bio_watermark'),
                  style: TextStyle(
                    fontSize: isMobile ? 100 : 150,
                    fontWeight: FontWeight.w900,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          ),

          _buildDecorOrb(Alignment(isRtl ? -0.8 : 0.8, -0.5), Colors.blue.withOpacity(0.12), 350),
          _buildDecorOrb(Alignment(isRtl ? 0.8 : -0.8, 0.5), Colors.cyan.withOpacity(0.12), 400),
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 30 : screenWidth * 0.08,
                      vertical: 60,
                    ),
                    child: Flex(
                      direction: isMobile ? Axis.vertical : Axis.horizontal,
                      textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                      crossAxisAlignment: isMobile
                          ? (isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start)
                          : CrossAxisAlignment.center,
                      children: [

                        Expanded(
                          flex: isMobile ? 0 : 2,
                          child: Container(
                            width: double.infinity,
                            child: Column(
                              crossAxisAlignment: isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                _buildBadge(t('bio_badge'), isRtl),
                                const SizedBox(height: 20),

                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    t('bio_name'),
                                    textAlign: isRtl ? TextAlign.right : TextAlign.left,
                                    style: TextStyle(
                                      fontSize: isMobile ? 48 : 64,
                                      fontWeight: FontWeight.w900,
                                      color: isDark ? Colors.white : Colors.black87,
                                      letterSpacing: isRtl ? 0 : -2,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                SizedBox(
                                  width: double.infinity,
                                  child: Text(
                                    t('bio_description'),
                                    textAlign: isRtl ? TextAlign.right : TextAlign.left,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      height: 1.6,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                if (isMobile) const SizedBox(height: 40),
                              ],
                            ),
                          ),
                        ),

                        if (!isMobile) const SizedBox(width: 80),

                        Expanded(
                          flex: isMobile ? 0 : 3,
                          child: Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
                            alignment: isRtl ? WrapAlignment.start : WrapAlignment.start,
                            children: [
                              _buildInfoCard(t('card_specialty_title'), t('card_specialty_val'), Icons.code, isDark, isMobile, isRtl),
                              _buildInfoCard(t('card_location_title'), t('card_location_val'), Icons.location_on, isDark, isMobile, isRtl),
                              _buildInfoCard(t('card_focus_title'), t('card_focus_val'), Icons.view_in_ar, isDark, isMobile, isRtl),
                              _buildInfoCard(t('card_persona_title'), t('card_persona_val'), Icons.computer_outlined, isDark, isMobile, isRtl),
                              _buildInfoCard(t('card_hardware_title'), t('card_hardware_val'), Icons.memory, isDark, isMobile, isRtl),
                              _buildInfoCard(t('card_goal_title'), t('card_goal_val'), Icons.rocket_launch, isDark, isMobile, isRtl),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, bool isRtl) {
    return Align(
      alignment: isRtl ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
              letterSpacing: isRtl ? 0 : 2,
              fontSize: 10
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, IconData icon, bool isDark, bool isMobile, bool isRtl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          width: isMobile ? double.infinity : 260,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.02),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
          ),
          child: Row(
            textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
            children: [
              Icon(icon, color: Colors.blue, size: 28),
              const SizedBox(width: 20),
              Flexible(
                child: Column(
                  crossAxisAlignment: isRtl ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                          title,
                          textAlign: isRtl ? TextAlign.right : TextAlign.left,
                          style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)
                      ),
                    ),
                    const SizedBox(height: 4),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        value,
                        textAlign: isRtl ? TextAlign.right : TextAlign.left,
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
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
          gradient: RadialGradient(colors: [color, color.withOpacity(0)]),
        ),
      ),
    );
  }
}