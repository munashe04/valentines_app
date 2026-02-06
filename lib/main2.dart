import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(CelestialHeartsApp());

class CelestialHeartsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Celestial Hearts',
      theme: ThemeData(
        primaryColor: Color(0xFF7C4DFF),
        hintColor: Color(0xFFFF4081),
        fontFamily: 'Inter',
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w300,
            color: Color(0xFF212121),
          ),
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w400,
            color: Color(0xFF424242),
          ),
          bodyMedium: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xFF616161),
            height: 1.6,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: EleganceScreen(),
    );
  }
}

// ======================= SIMPLE STORAGE =======================
// Using static variables - works everywhere but resets on app close
// For a simple Valentine's app, this is acceptable
class AppState {
  static int unlockedDays = 1;

  static void unlockAllDays() {
    unlockedDays = 6;
  }

  static void unlockNextDay() {
    if (unlockedDays < 6) {
      unlockedDays++;
    }
  }
}

// ======================= ELEGANT WELCOME =======================
class EleganceScreen extends StatefulWidget {
  @override
  _EleganceScreenState createState() => _EleganceScreenState();
}

class _EleganceScreenState extends State<EleganceScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.3, 1, curve: Curves.easeOut),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.9, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startJourney(bool unlockAll) {
    if (unlockAll) {
      AppState.unlockedDays = 6;
    } else {
      AppState.unlockedDays = 1;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CountdownHomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAFAFA),
              Color(0xFFF5F5F5),
              Color(0xFFEEEEEE),
            ],
          ),
        ),
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Stack(
              children: [
                // Background pattern
                Positioned.fill(
                  child: CustomPaint(
                    painter: _GeometricPatternPainter(_controller.value),
                  ),
                ),

                Center(
                  child: Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Opacity(
                      opacity: _fadeAnimation.value,
                      child: Padding(
                        padding: EdgeInsets.all(32),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Elegant icon
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF7C4DFF),
                                    Color(0xFFB388FF),
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Color(0xFF7C4DFF).withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.favorite,
                                size: 60,
                                color: Colors.white,
                              ),
                            ),

                            SizedBox(height: 40),

                            // Title
                            Text(
                              'Celestial Hearts',
                              style: TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.w300,
                                color: Color(0xFF212121),
                                letterSpacing: 1.5,
                              ),
                            ),

                            SizedBox(height: 16),

                            // Subtitle
                            Text(
                              'An elegant countdown to Valentine\'s',
                              style: TextStyle(
                                fontSize: 18,
                                color: Color(0xFF757575),
                                fontStyle: FontStyle.italic,
                              ),
                            ),

                            SizedBox(height: 60),

                            // Main journey button
                            _buildElegantButton(
                              title: 'Begin the Journey',
                              subtitle: 'Daily surprises leading to Valentine\'s',
                              icon: Icons.arrow_forward,
                              color: Color(0xFF7C4DFF),
                              onTap: () => _startJourney(false),
                            ),

                            SizedBox(height: 20),

                            // Quick access button
                            _buildElegantButton(
                              title: 'View All Now',
                              subtitle: 'Experience everything immediately',
                              icon: Icons.flash_on,
                              color: Color(0xFFFF4081),
                              onTap: () => _startJourney(true),
                            ),

                            SizedBox(height: 40),

                            // Subtle fortune hint
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MysticalFortuneScreen(),
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: Color(0xFFBDBDBD),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.auto_awesome,
                                      size: 18,
                                      color: Color(0xFF7C4DFF),
                                    ),
                                    SizedBox(width: 8),
                                    Text(
                                      'Mystical Fortune',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Color(0xFF757575),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildElegantButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
            border: Border.all(
              color: Colors.black.withOpacity(0.05),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: color,
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF212121),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF757575),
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
}

class _GeometricPatternPainter extends CustomPainter {
  final double animationValue;

  _GeometricPatternPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFE1BEE7).withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final random = Random(42);

    for (int i = 0; i < 12; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = 8 + random.nextDouble() * 16;
      final opacity = 0.1 + random.nextDouble() * 0.2;

      final path = Path()
        ..addOval(Rect.fromCircle(center: Offset(x, y), radius: radius))
        ..addOval(Rect.fromCircle(center: Offset(x + 10, y + 10), radius: radius * 0.7));

      paint.color = Color(0xFF7C4DFF).withOpacity(opacity * animationValue);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ======================= COUNTDOWN HOME SCREEN =======================
class CountdownHomeScreen extends StatefulWidget {
  @override
  _CountdownHomeScreenState createState() => _CountdownHomeScreenState();
}

class _CountdownHomeScreenState extends State<CountdownHomeScreen> {
  int unlockedDays = AppState.unlockedDays;
  int daysRemaining = 0;

  final List<DayContent> dailyContent = [
    DayContent(
      dayNumber: 1,
      title: "Whispers of Anticipation",
      message: "Some moments are worth waiting for. Today, I find myself thinking "
          "about the quiet ways you make ordinary days extraordinary.",
      color: Color(0xFFF3E5F5),
      accentColor: Color(0xFF7C4DFF),
      icon: Icons.volume_up,
      task: "Share something you're looking forward to",
    ),
    DayContent(
      dayNumber: 2,
      title: "Subtle Connections",
      message: "There's beauty in the spaces between words, "
          "in the glances that say more than sentences ever could.",
      color: Color(0xFFE8EAF6),
      accentColor: Color(0xFF5C6BC0),
      icon: Icons.link,
      task: "Recall a meaningful silence we shared",
    ),
    DayContent(
      dayNumber: 3,
      title: "Nuanced Understanding",
      message: "Understanding someone isn't about grand gestures, "
          "but noticing the small things—how you take your coffee, "
          "what makes you laugh, when you need space.",
      color: Color(0xFFE0F2F1),
      accentColor: Color(0xFF26A69A),
      icon: Icons.visibility,
      task: "Share an observation you've made recently",
    ),
    DayContent(
      dayNumber: 4,
      title: "Gentle Expectations",
      message: "Not all promises need to be spoken aloud. "
          "Some exist in the quiet certainty of knowing "
          "someone will be there.",
      color: Color(0xFFFCE4EC),
      accentColor: Color(0xFFEC407A),
      icon: Icons.bookmark_border,
      task: "What's one unspoken understanding between us?",
    ),
    DayContent(
      dayNumber: 5,
      title: "Quiet Resonance",
      message: "Some connections don't need constant validation. "
          "They exist in the comfortable spaces between conversations, "
          "in the ease of simply being together.",
      color: Color(0xFFE8F5E9),
      accentColor: Color(0xFF66BB6A),
      icon: Icons.vibration,
      task: "Describe a moment that felt perfectly comfortable",
    ),
    DayContent(
      dayNumber: 6,
      title: "The Question",
      message: "After all these days of quiet anticipation, "
          "of noticing and appreciating, there's one question "
          "that feels both inevitable and extraordinary.",
      color: Color(0xFFFFF3E0),
      accentColor: Color(0xFFFF9800),
      icon: Icons.question_answer,
      task: "Consider what makes something truly meaningful",
      isFinalDay: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _calculateDays();
  }

  void _calculateDays() {
    final today = DateTime.now();
    final valentinesDay = DateTime(today.year, 2, 14);

    if (today.isAfter(valentinesDay)) {
      daysRemaining = DateTime(today.year + 1, 2, 14).difference(today).inDays;
    } else {
      daysRemaining = valentinesDay.difference(today).inDays;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          // Elegant header
          SliverAppBar(
            expandedHeight: 200,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF7C4DFF).withOpacity(0.9),
                      Color(0xFFB388FF).withOpacity(0.7),
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '$daysRemaining',
                        style: TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'Days Until Valentine\'s',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white.withOpacity(0.9),
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Days grid
          SliverPadding(
            padding: EdgeInsets.all(24),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final day = dailyContent[index];
                  final isUnlocked = day.dayNumber <= unlockedDays;

                  return _buildDayCard(day, isUnlocked);
                },
                childCount: dailyContent.length,
              ),
            ),
          ),
        ],
      ),

      // Unlock button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            unlockedDays = dailyContent.length;
            AppState.unlockedDays = unlockedDays;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('All days unlocked 🎉'),
              backgroundColor: Color(0xFF66BB6A),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          );
        },
        child: Icon(Icons.lock_open),
        backgroundColor: Color(0xFF7C4DFF),
        elevation: 2,
      ),
    );
  }

  Widget _buildDayCard(DayContent day, bool isUnlocked) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isUnlocked ? () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ElegantDayScreen(
                day: day,
                onComplete: () {
                  if (day.dayNumber == unlockedDays && unlockedDays < dailyContent.length) {
                    setState(() {
                      unlockedDays++;
                      AppState.unlockedDays = unlockedDays;
                    });
                  }
                },
              ),
            ),
          );
        } : null,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: isUnlocked ? day.color : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Stack(
            children: [
              // Background pattern
              Positioned.fill(
                child: CustomPaint(
                  painter: _DayCardPatternPainter(day.accentColor.withOpacity(0.05)),
                ),
              ),

              // Content
              Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Day number with icon
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: day.accentColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: day.isFinalDay
                            ? Text(
                          '💝',
                          style: TextStyle(fontSize: 24),
                        )
                            : Text(
                          '${day.dayNumber}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: day.accentColor,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 16),

                    // Title
                    Text(
                      day.title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isUnlocked ? Color(0xFF424242) : Colors.grey.shade400,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    Spacer(),

                    // Status indicator
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isUnlocked
                            ? day.accentColor.withOpacity(0.1)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isUnlocked ? Icons.check_circle : Icons.lock,
                            size: 14,
                            color: isUnlocked ? day.accentColor : Colors.grey.shade400,
                          ),
                          SizedBox(width: 6),
                          Text(
                            isUnlocked ? 'Unlocked' : 'Locked',
                            style: TextStyle(
                              fontSize: 12,
                              color: isUnlocked ? day.accentColor : Colors.grey.shade400,
                            ),
                          ),
                        ],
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
}

class _DayCardPatternPainter extends CustomPainter {
  final Color color;

  _DayCardPatternPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Draw subtle dots pattern
    final dotSize = 2.0;
    final spacing = 15.0;

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height; y += spacing) {
        final dx = x + (y % (spacing * 2) == 0 ? spacing / 2 : 0);
        canvas.drawCircle(Offset(dx, y), dotSize, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ======================= DAY SCREEN =======================
class ElegantDayScreen extends StatelessWidget {
  final DayContent day;
  final VoidCallback onComplete;

  const ElegantDayScreen({
    required this.day,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: day.color,
      body: CustomScrollView(
        slivers: [
          // App bar
          SliverAppBar(
            expandedHeight: 150,
            backgroundColor: day.color,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: day.accentColor),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      day.color,
                      day.color.withOpacity(0.9),
                    ],
                  ),
                ),
              ),
              titlePadding: EdgeInsets.only(left: 72, bottom: 16),
              title: Text(
                'Day ${day.dayNumber}',
                style: TextStyle(
                  color: day.accentColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    day.title,
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w300,
                      color: day.accentColor,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: 32),

                  // Message
                  Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          day.icon,
                          size: 36,
                          color: day.accentColor,
                        ),
                        SizedBox(height: 20),
                        Text(
                          day.message,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF616161),
                            height: 1.8,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 40),

                  // Task
                  Container(
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: day.accentColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: day.accentColor.withOpacity(0.2),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: day.accentColor.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.assignment,
                                color: day.accentColor,
                                size: 20,
                              ),
                            ),
                            SizedBox(width: 16),
                            Text(
                              'Today\'s Reflection',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                                color: day.accentColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        Text(
                          day.task,
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF757575),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 40),

                  // Continue button
                  if (!day.isFinalDay)
                    Material(
                      color: day.accentColor,
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          onComplete();
                          Navigator.pop(context);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          child: Center(
                            child: Text(
                              'Continue Tomorrow',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                  if (day.isFinalDay)
                    Material(
                      color: Color(0xFFFF4081),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ElegantProposalScreen(),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 18),
                          child: Center(
                            child: Text(
                              'Continue to Question',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================= PROPOSAL SCREEN =======================
class ElegantProposalScreen extends StatefulWidget {
  @override
  _ElegantProposalScreenState createState() => _ElegantProposalScreenState();
}

class _ElegantProposalScreenState extends State<ElegantProposalScreen> {
  bool _runAwayMode = false;
  Offset _noButtonPosition = Offset.zero;
  int _yesTapCount = 0;
  String _message = "After these days of quiet anticipation,";

  List<String> _persuasionMessages = [
    "Our countdown led us here!",
    "Every day was thinking of you!",
    "You're the reason for this journey!",
    "My heart has been asking this all along!",
    "Please say yes and make me complete! 💘",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFAFAFA),
              Color(0xFFF5F5F5),
            ],
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Elegant icon
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF7C4DFF),
                            Color(0xFFFF4081),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xFFFF4081).withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Icon(
                        Icons.favorite,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(height: 48),

                    // Message
                    Text(
                      _message,
                      style: TextStyle(
                        fontSize: 18,
                        color: Color(0xFF757575),
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    SizedBox(height: 24),

                    Container(
                      padding: EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Will you be my Valentine?",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFF212121),
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Not as a grand declaration, but as a quiet hope",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF757575),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // Yes button
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _yesTapCount++;
                        });

                        if (_yesTapCount >= 3) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CelebrationScreen(),
                            ),
                          );
                        } else if (_yesTapCount == 1) {
                          setState(() {
                            _message = "Tap ${3 - _yesTapCount} more times to say YES! 💕";
                          });
                        }
                      },
                      icon: Icon(Icons.favorite_border),
                      label: Text('Yes'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF66BB6A),
                        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    // No button
                    if (!_runAwayMode)
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _runAwayMode = true;
                            final screenWidth = MediaQuery.of(context).size.width;
                            final screenHeight = MediaQuery.of(context).size.height;

                            _noButtonPosition = Offset(
                              Random().nextDouble() * (screenWidth - 100),
                              Random().nextDouble() * (screenHeight - 100),
                            );
                          });
                        },
                        icon: Icon(Icons.close),
                        label: Text('Not Yet'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Color(0xFFF44336), padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          side: BorderSide(color: Color(0xFFF44336)),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Runaway No button
            if (_runAwayMode)
              Positioned(
                left: _noButtonPosition.dx,
                top: _noButtonPosition.dy,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      final screenWidth = MediaQuery.of(context).size.width;
                      final screenHeight = MediaQuery.of(context).size.height;

                      _noButtonPosition = Offset(
                        Random().nextDouble() * (screenWidth - 100),
                        Random().nextDouble() * (screenHeight - 100),
                      );

                      if (_persuasionMessages.isNotEmpty) {
                        _message = _persuasionMessages.removeAt(0);
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF44336),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.3),
                          blurRadius: 15,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.close, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Not Yet',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ======================= CELEBRATION SCREEN =======================
class CelebrationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF7C4DFF),
              Color(0xFFB388FF),
              Color(0xFFFF4081),
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.celebration,
                  size: 100,
                  color: Colors.white,
                ),

                SizedBox(height: 40),

                Text(
                  "YES! 💖",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 20),

                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "You've made me the happiest person!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 16),

                      Text(
                        "Thank you for saying yes. "
                            "This is just the beginning of our beautiful journey together. "
                            "Happy Valentine's Day! 🌹",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 40),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  icon: Icon(Icons.replay, color: Colors.white),
                  label: Text('Start Over'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withOpacity(0.2),
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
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

// ======================= FORTUNE SCREEN =======================
class MysticalFortuneScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF212121),
              Color(0xFF424242),
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Celestial Insight",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "What do the stars whisper today?",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.7),
                    fontStyle: FontStyle.italic,
                  ),
                ),

                SizedBox(height: 48),

                // Crystal ball
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.9),
                        Color(0xFF7C4DFF).withOpacity(0.7),
                        Colors.transparent,
                      ],
                      stops: [0.1, 0.5, 1.0],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF7C4DFF).withOpacity(0.5),
                        blurRadius: 40,
                        spreadRadius: 20,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text(
                        _getRandomFortune(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                          height: 1.6,
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 48),

                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    'Return',
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getRandomFortune() {
    final fortunes = [
      "The universe whispers of connections deepening in quiet moments",
      "Celestial patterns suggest shared understanding beyond words",
      "Stars align for meaningful conversations and gentle revelations",
      "The cosmos speaks of appreciation expressed in subtle ways",
      "Tonight's constellations hint at romantic possibilities unfolding",
    ];
    return fortunes[Random().nextInt(fortunes.length)];
  }
}

// ======================= DATA MODEL =======================
class DayContent {
  final int dayNumber;
  final String title;
  final String message;
  final Color color;
  final Color accentColor;
  final IconData icon;
  final String task;
  final bool isFinalDay;

  DayContent({
    required this.dayNumber,
    required this.title,
    required this.message,
    required this.color,
    required this.accentColor,
    required this.icon,
    required this.task,
    this.isFinalDay = false,
  });
}