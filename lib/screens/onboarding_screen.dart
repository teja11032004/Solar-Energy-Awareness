import 'dart:async';
import 'package:flutter/material.dart';

/// Place this file at: lib/screens/onboarding_screen.dart
/// Navigate to it with: Navigator.pushNamed(context, '/onboarding');

class AppColors {
  static const solarYellow = Color(0xFFF9A825);
  static const ecoGreen = Color(0xFF4CAF50);
  static const skyBlue = Color(0xFF29B6F6);
  static const earthBrown = Color(0xFF795548);
  static const bg = Color(0xFFF7F8FA);
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  // Carousel controller and timer
  final PageController _pageController = PageController();
  Timer? _carouselTimer;
  int _currentSlide = 0;

  // Animation controllers for card entrance
  late AnimationController _card1Controller;
  late AnimationController _card2Controller;

  final List<_BenefitSlide> _benefits = [
    _BenefitSlide(
      title: 'Cost Savings',
      subtitle: 'Save on electricity & diesel costs — long term savings.',
      emoji: '💰',
    ),
    _BenefitSlide(
      title: 'Eco Friendly',
      subtitle: 'Reduce CO₂ emissions and protect the earth.',
      emoji: '🌱',
    ),
    _BenefitSlide(
      title: 'Improved Yields',
      subtitle: 'Reliable power can improve irrigation and productivity.',
      emoji: '🌾',
    ),
  ];

  @override
  void initState() {
    super.initState();

    _card1Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _card2Controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    // Start entrance animations slightly staggered
    _card1Controller.forward().whenComplete(() {
      _card2Controller.forward();
    });

    // Start carousel timer
    _startCarouselTimer();
  }

  void _startCarouselTimer() {
    _carouselTimer?.cancel();
    _carouselTimer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_benefits.isEmpty || !_pageController.hasClients) return;
      _currentSlide = (_currentSlide + 1) % _benefits.length;
      _pageController.animateToPage(
        _currentSlide,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
      setState(() {});
    });
  }

  void _stopCarouselTimer() {
    _carouselTimer?.cancel();
    _carouselTimer = null;
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    _card1Controller.dispose();
    _card2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: LayoutBuilder(builder: (ctx, constraints) {
          final isWide = constraints.maxWidth >= 760;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              children: [
                // Header: small brand area (optional)
                Row(
                  children: [
                    // a small logo circle
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppColors.solarYellow,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 6,
                              offset: const Offset(0, 3)),
                        ],
                      ),
                      child: const Icon(Icons.wb_sunny,
                          color: Colors.black, size: 26),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'SolarAware',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                    const Spacer(),
                    // optional skip or language button could be here
                    TextButton(
                      onPressed: () => Navigator.pushReplacementNamed(context, '/home'),
                      child: Text('Skip',
                          style: TextStyle(color: Colors.grey.shade600)),
                    )
                  ],
                ),

                const SizedBox(height: 18),

                // Title / short intro
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Learn how solar can transform your farm',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                // Two cards area
                Expanded(
                  child: isWide ? _buildRowCards() : _buildColumnCards(),
                ),

                // Get Started button
                const SizedBox(height: 14),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.solarYellow,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 6,
                    ),
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 6),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildRowCards() {
    return Row(
      children: [
        Expanded(
          child: FadeTransition(
            opacity: _card1Controller.drive(CurveTween(curve: Curves.easeIn)),
            child: SlideTransition(
              position: _card1Controller.drive(
                Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOut)),
              ),
              child: _WhySolarCard(),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: FadeTransition(
            opacity: _card2Controller.drive(CurveTween(curve: Curves.easeIn)),
            child: SlideTransition(
              position: _card2Controller.drive(
                Tween<Offset>(begin: const Offset(0, 0.18), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOut)),
              ),
              child: _BenefitsCard(
                pageController: _pageController,
                benefits: _benefits,
                onUserInteraction: () {
                  // pause carousel while user interacts, then restart
                  _stopCarouselTimer();
                  Future.delayed(const Duration(seconds: 3), _startCarouselTimer);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildColumnCards() {
    return Column(
      children: [
        Expanded(
          flex: 6,
          child: FadeTransition(
            opacity: _card1Controller.drive(CurveTween(curve: Curves.easeIn)),
            child: SlideTransition(
              position: _card1Controller.drive(
                Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOut)),
              ),
              child: _WhySolarCard(),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Expanded(
          flex: 6,
          child: FadeTransition(
            opacity: _card2Controller.drive(CurveTween(curve: Curves.easeIn)),
            child: SlideTransition(
              position: _card2Controller.drive(
                Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
                    .chain(CurveTween(curve: Curves.easeOut)),
              ),
              child: _BenefitsCard(
                pageController: _pageController,
                benefits: _benefits,
                onUserInteraction: () {
                  _stopCarouselTimer();
                  Future.delayed(const Duration(seconds: 3), _startCarouselTimer);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _WhySolarCard extends StatelessWidget {
  const _WhySolarCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.ecoGreen.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.auto_graph, color: AppColors.ecoGreen),
            ),
            const SizedBox(height: 16),
            const Text(
              'Why Solar?',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Solar energy is a clean, renewable, and cost-effective way to power your farm operations.',
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.blueGrey.shade600,
              ),
            ),
            const SizedBox(height: 16),
            // a small graphic or list
            _buildMiniList([
              'Lower Bills',
              'Energy Independence',
              'Low Maintenance',
            ]),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildMiniList(List<String> items) {
    return Column(
      children: items
          .map((it) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle,
                        color: AppColors.ecoGreen, size: 18),
                    const SizedBox(width: 8),
                    Text(it,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500, fontSize: 14)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _BenefitsCard extends StatelessWidget {
  const _BenefitsCard({
    required this.pageController,
    required this.benefits,
    this.onUserInteraction,
  });

  final PageController pageController;
  final List<_BenefitSlide> benefits;
  final VoidCallback? onUserInteraction;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: GestureDetector(
        onPanDown: (_) => onUserInteraction?.call(),
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: pageController,
                itemCount: benefits.length,
                itemBuilder: (ctx, index) {
                  final b = benefits[index];
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(b.emoji, style: const TextStyle(fontSize: 44)),
                        const SizedBox(height: 16),
                        Text(
                          b.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          b.subtitle,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blueGrey.shade500,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // dots
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  benefits.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.solarYellow.withValues(alpha: 0.3),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _BenefitSlide {
  final String title;
  final String subtitle;
  final String emoji;

  _BenefitSlide({
    required this.title,
    required this.subtitle,
    this.emoji = '🌞',
  });
}
