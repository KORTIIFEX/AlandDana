import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:audioplayers/audioplayers.dart';

import 'language_data.dart';

import 'Sections/biography_page.dart';
import 'Sections/certificate_page.dart';
import 'Sections/contact_page.dart';
import 'Sections/home_page.dart';
import 'Sections/specialist_page.dart';

void main() => runApp(const MyPortfolio());

class MyPortfolio extends StatefulWidget {
  const MyPortfolio({super.key});

  @override
  State<MyPortfolio> createState() => _MyPortfolioState();
}

class _MyPortfolioState extends State<MyPortfolio> {
  ThemeMode _themeMode = ThemeMode.dark;
  bool _hasStarted = false;
  String _currentLang = 'en';
  final AudioPlayer _audioPlayer = AudioPlayer();

  void toggleTheme() => setState(() =>
  _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  void toggleLanguage() => setState(() => _currentLang = _currentLang == 'en' ? 'ku' : 'en');

  String t(String key) => LanguageData.translations[_currentLang]?[key] ?? key;

  void _enterWebsite() async {
    setState(() => _hasStarted = true);
    try {
      await _audioPlayer.stop();
      await _audioPlayer.setSource(AssetSource('audio/music.mp3'));
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.setVolume(0.5);
      await _audioPlayer.resume();
    } catch (e) {
      debugPrint("Audio Error: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
      darkTheme: ThemeData(brightness: Brightness.dark, useMaterial3: true),
      home: Directionality(
        textDirection: _currentLang == 'ku' ? TextDirection.rtl : TextDirection.ltr,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 1000),
          child: _hasStarted
              ? PortfolioMainScreen(
            themeMode: _themeMode,
            toggleTheme: toggleTheme,
            audioPlayer: _audioPlayer,
            lang: _currentLang,
            toggleLang: toggleLanguage,
            t: t,
          )
              : EntrySplash(onStart: _enterWebsite, t: t),
        ),
      ),
    );
  }
}


class EntrySplash extends StatefulWidget {
  final VoidCallback onStart;
  final String Function(String) t;
  const EntrySplash({super.key, required this.onStart, required this.t});

  @override
  State<EntrySplash> createState() => _EntrySplashState();
}

class _EntrySplashState extends State<EntrySplash> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFF020617),
        body: Focus(
          autofocus: true,
          onKeyEvent: (node, event) {
            widget.onStart();
            return KeyEventResult.handled;
          },
          child: GestureDetector(
            onTap: widget.onStart,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(colors: [Colors.blue.withOpacity(0.1), Colors.transparent]),
                    ),
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(widget.t('welcome'), style: const TextStyle(color: Colors.blueAccent, fontSize: 12, letterSpacing: 6)),
                      const SizedBox(height: 10),
                      Text(widget.t('name'), style: const TextStyle(color: Colors.white, fontSize: 54, fontWeight: FontWeight.w900)),
                      Text(widget.t('job'), style: const TextStyle(color: Colors.white38, fontSize: 14, letterSpacing: 2)),
                      const SizedBox(height: 100),
                      FadeTransition(
                        opacity: _controller,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            border: Border.all(color: Colors.white10),
                            color: Colors.white.withOpacity(0.05),
                          ),
                          child: Text(widget.t('start_btn'),
                              style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


class PortfolioMainScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback toggleTheme;
  final AudioPlayer audioPlayer;
  final String lang;
  final VoidCallback toggleLang;
  final String Function(String) t;

  const PortfolioMainScreen({
    super.key,
    required this.themeMode,
    required this.toggleTheme,
    required this.audioPlayer,
    required this.lang,
    required this.toggleLang,
    required this.t,
  });

  @override
  State<PortfolioMainScreen> createState() => _PortfolioMainScreenState();
}

class _PortfolioMainScreenState extends State<PortfolioMainScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  void scrollTo(int index) {
    setState(() => _currentIndex = index);
    _pageController.animateToPage(index,
        duration: const Duration(milliseconds: 1000), curve: Curves.fastLinearToSlowEaseIn);
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = widget.themeMode == ThemeMode.dark;
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmall = screenWidth < 850;
    final bool isRtl = widget.lang == 'ku';

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: _buildAppBar(isDark, screenWidth, isSmall, isRtl),
      ),
      body: PageView(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        physics: const BouncingScrollPhysics(),
        onPageChanged: (i) => setState(() => _currentIndex = i),
        children: [
          HomePage(t: widget.t, lang: widget.lang),
          BiographyPage(t: widget.t, lang: widget.lang),
          SpecialistPage(t: widget.t, lang: widget.lang),
          CertificatePage(t: widget.t, lang: widget.lang),
          ContactPage(t: widget.t, lang: widget.lang),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool isDark, double width, bool isSmall, bool isRtl) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: isSmall ? 10 : width * 0.05, vertical: 15),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: widget.toggleTheme,
                  icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode, size: 20),
                ),
                TextButton(
                  onPressed: widget.toggleLang,
                  child: Text(
                    widget.lang == 'en' ? "KU" : "EN",
                    style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
                Container(
                  height: 20,
                  width: 1,
                  color: isDark ? Colors.white10 : Colors.black12,
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _navBtn(widget.t('nav_home'), 0, isDark, isSmall),
                        _navBtn(widget.t('nav_bio'), 1, isDark, isSmall),
                        _navBtn(widget.t('nav_skills'), 2, isDark, isSmall),
                        _navBtn(widget.t('nav_certs'), 3, isDark, isSmall),
                        _navBtn(widget.t('nav_contact'), 4, isDark, isSmall),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _navBtn(String label, int index, bool isDark, bool isSmall) {
    final bool isActive = _currentIndex == index;
    return InkWell(
      onTap: () => scrollTo(index),
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: isSmall ? 8 : 14, vertical: 8),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.blueAccent : (isDark ? Colors.white70 : Colors.black87),
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: isSmall ? 11 : 14,
          ),
        ),
      ),
    );
  }
}