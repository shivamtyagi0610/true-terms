import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trust_assistant/providers/navigation_provider.dart';
import 'package:trust_assistant/providers/theme_provider.dart';
import 'package:trust_assistant/screens/auth_wrapper.dart';
import 'package:trust_assistant/screens/history_screen.dart';
import 'package:trust_assistant/screens/home_screen.dart';
import 'package:trust_assistant/screens/login_screen.dart';
import 'package:trust_assistant/screens/settings_screen.dart';
import 'package:trust_assistant/screens/signup_screen.dart';
import 'package:trust_assistant/widgets/bottom_nav_bar.dart';
import 'package:trust_assistant/widgets/custom_app_bar.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(                          // ← yeh change
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
      ],
      child: const TrustAssistantApp(),
    ),
  );
}

class TrustAssistantApp extends StatelessWidget {
  const TrustAssistantApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Trust Assistant',
          debugShowCheckedModeBanner: false,
          theme: themeProvider.currentTheme,

          // ────────────────────────────────────────────────
          // Important changes start here
          // ────────────────────────────────────────────────
          initialRoute: '/',                         // ← yeh line add karo
          home: null,                                 // ← home ko null / hata do

          routes: {
            '/': (context) => const AuthWrapper(),    // Auth check → login ya home
            '/login': (context) => const LoginScreen(),
            '/signup': (context) => const SignupScreen(),
            '/main': (context) => const MainNavigation(),  // bottom nav wala screen
            // '/home': (context) => const HomeScreen(),    // ← ab iski zarurat nahi (main ke andar hai)
          },
          // ────────────────────────────────────────────────
        );
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});


  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  final List<Widget> _screens = const [
    HomeScreen(),
    HistoryScreen(),
    SettingsScreen(),
  ];

  bool _isNavBarVisible = true;
  Timer? _hideTimer;

  late PageController _pageController;  // ← Naya add kiya

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _startHideTimer();
  }

  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() => _isNavBarVisible = false);
      }
    });
  }

  void _showNavBar() {
    if (!_isNavBarVisible) {
      setState(() => _isNavBarVisible = true);
    }
    _startHideTimer();
  }

  void _onScreenTouch() {
    _showNavBar();
  }


  void _onPageChanged(int index) {
    context.read<NavigationProvider>().setIndex(index);
    _showNavBar();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nav = context.watch<NavigationProvider>();

    return Scaffold(
      extendBody: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: CustomAppBar(
          title: 'Trust Assistant',
          showActions: true,
        ),
      ),
      body: Column(
          children: [
      Expanded(
      child: Listener(
        onPointerDown: (_) => _onScreenTouch(),
        onPointerMove: (_) => _onScreenTouch(),
        onPointerUp: (_) => _onScreenTouch(),
        behavior: HitTestBehavior.translucent,
        child: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          physics: const BouncingScrollPhysics(),
          children: _screens,
        ),
      ),
      ),
          ],
      ),
      bottomNavigationBar: AnimatedSlide(
        offset: _isNavBarVisible ? Offset.zero : const Offset(0, 1.5),
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        child: AnimatedOpacity(
          opacity: _isNavBarVisible ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 400),
          child: IgnorePointer(
            ignoring: !_isNavBarVisible,
            child: BottomNavBar(
              currentIndex: nav.currentIndex,
              onTap: (index) {
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
                nav.setIndex(index);
                _showNavBar();
              },
            ),
          ),
        ),
      ),
    );
  }
}