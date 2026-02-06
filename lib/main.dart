import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:html' if (dart.library.io) 'dart:io' as io;
import 'dart:js' as js;


void main() => runApp(PaidasHeartApp());

class PaidasHeartApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'For My Mai Mwana 💘',
      theme: ThemeData(
        primaryColor: Color(0xFFE91E63),
        hintColor: Color(0xFFFF4081),
        fontFamily: 'Dancing Script',
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontSize: 42,
            fontWeight: FontWeight.w700,
            color: Color(0xFF880E4F),
            shadows: [
              Shadow(
                blurRadius: 3,
                color: Colors.pinkAccent.withOpacity(0.3),
                offset: Offset(2, 2),
              ),
            ],
          ),
          headlineMedium: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w600,
            color: Color(0xFFAD1457),
            fontStyle: FontStyle.italic,
          ),
          headlineSmall: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            color: Color(0xFF4A148C),
            height: 1.8,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: RomanticWelcomeScreen(),
    );
  }
}

// ======================= ROMANTIC WELCOME =======================
class RomanticWelcomeScreen extends StatefulWidget {
  @override
  _RomanticWelcomeScreenState createState() => _RomanticWelcomeScreenState();
}

class AppState {
  static int get unlockedDays {
    if (js.context.hasProperty('localStorage')) {
      final saved = js.context.callMethod('localStorage.getItem', ['valentine_day']);
      return saved != null ? int.tryParse(saved) ?? 1 : 1;
    }
    return 1;
  }

  static set unlockedDays(int day) {
    if (js.context.hasProperty('localStorage')) {
      js.context.callMethod('localStorage.setItem', ['valentine_day', day.toString()]);
    }
  }

  static void unlockAllDays() {
    unlockedDays = 7;
  }

  static void unlockNextDay() {
    if (unlockedDays < 7) {
      unlockedDays = unlockedDays + 1;
    }
  }
}

class _RomanticWelcomeScreenState extends State<RomanticWelcomeScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _heartBeat;
  late Animation<Color?> _colorAnimation;
  List<String> _floatingHearts = [];
  bool _showButton = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 1),
      vsync: this,
    )..repeat(reverse: true);

    _heartBeat = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _colorAnimation = ColorTween(
      begin: Color(0xFFFF80AB),
      end: Color(0xFFE91E63),
    ).animate(_controller);

    // Create floating hearts
    final random = Random();
    for (int i = 0; i < 15; i++) {
      _floatingHearts.add(
        String.fromCharCode(0x1F493 + random.nextInt(5)), // Heart emojis
      );
    }

    // Show button after animation
    Future.delayed(Duration(seconds: 2), () {
      setState(() => _showButton = true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
              Color(0xFFFFEBEE),
              Color(0xFFFCE4EC),
              Color(0xFFF8BBD0),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Floating hearts background
            for (int i = 0; i < _floatingHearts.length; i++)
              Positioned(
                left: (i * 70) % MediaQuery.of(context).size.width,
                top: (i * 60) % MediaQuery.of(context).size.height,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, sin(_controller.value * 2 * pi + i) * 20),
                      child: Text(
                        _floatingHearts[i],
                        style: TextStyle(fontSize: 36),
                      ),
                    );
                  },
                ),
              ),

            Center(
              child: Padding(
                padding: EdgeInsets.all(40),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Beating heart with personal message
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: _heartBeat.value,
                          child: Column(
                            children: [
                              Container(
                                width: 150,
                                height: 150,
                                decoration: BoxDecoration(
                                  gradient: RadialGradient(
                                    colors: [
                                      _colorAnimation.value!,
                                      Color(0xFF880E4F),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.pink.withOpacity(0.5),
                                      blurRadius: 30,
                                      spreadRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.favorite,
                                  size: 80,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                'For My Mai Mwana 💖',
                                style: TextStyle(
                                  fontSize: 28,
                                  color: Color(0xFF880E4F),
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Dancing Script',
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 30),

                    // Personal message from Munashe
                    Container(
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.2),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            'My Dearest Paida,',
                            style: TextStyle(
                              fontSize: 24,
                              color: Color(0xFFE91E63),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Dancing Script',
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'I created this just for you, my love. '
                                'For 7 days, I\'ll share what\'s in my heart, '
                                'leading to a very special question on Valentine\'s Day.',
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF4A148C),
                              height: 1.6,
                              fontStyle: FontStyle.italic,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'With all my love,',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFE91E63),
                            ),
                          ),
                          Text(
                            'Munashe 💘',
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xFFC2185B),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Dancing Script',
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // Romantic button with fade-in
                    AnimatedOpacity(
                      opacity: _showButton ? 1.0 : 0.0,
                      duration: Duration(seconds: 1),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (context, animation, secondaryAnimation) =>
                                    RomanticHomeScreen(),
                                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                  return FadeTransition(
                                    opacity: animation,
                                    child: child,
                                  );
                                },
                              ),
                            );
                          },
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 50, vertical: 20),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFE91E63),
                                  Color(0xFFFF4081),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pink.withOpacity(0.4),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.favorite_border,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(width: 15),
                                Text(
                                  'Begin Our 7-Day Love Journey',
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20),

                    AnimatedOpacity(
                      opacity: _showButton ? 1.0 : 0.0,
                      duration: Duration(seconds: 1),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RomanticProposalScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'Go straight to my heart\'s question 💘',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF880E4F),
                            decoration: TextDecoration.underline,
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
      ),
    );
  }
}

// ======================= ROMANTIC HOME SCREEN =======================
class RomanticHomeScreen extends StatefulWidget {
  @override
  _RomanticHomeScreenState createState() => _RomanticHomeScreenState();
}

class _RomanticHomeScreenState extends State<RomanticHomeScreen> {
  int currentDay = 1;
  List<bool> completedDays = List.filled(7, false);

  final List<RomanticDay> romanticDays = [
    RomanticDay(
      day: 1,
      title: "Day 1: My Beautiful Paida",
      romanticMessage: "My dearest Mai Mwana, from the moment I met you, my world changed. "
          "Your smile lights up my darkest days, your laughter is my favorite sound. "
          "I remember the first time I saw you - you took my breath away and never gave it back. "
          "You are my sunrise and my sunset, my beginning and my end. 💖",
      challenge: "💕 Personal Challenge: Take a selfie of your beautiful smile and send it to me",
      color: Color(0xFFFFEBEE),
      icon: Icons.favorite,
      personalNote: "I want to see that smile and those dimples that makes my heart skip a beat",
    ),
    RomanticDay(
      day: 2,
      title: "Day 2: Memories We've Made",
      romanticMessage: "My sweet Paida, every memory with you is a treasure I hold close to my heart. "
          "Remember our first date? The way you looked at me made me feel like the luckiest man alive. "
          "Or that time we had our little road trip? I replay those moments in my mind constantly. "
          "With you, every ordinary moment becomes extraordinary. 🌟",
      challenge: "📸 Sweet Challenge: Send me a photo from one of our favorite memories together",
      color: Color(0xFFFCE4EC),
      icon: Icons.photo_library,
      personalNote: "I'd love to remember that special moment with you",
    ),
    RomanticDay(
      day: 3,
      title: "Day 3: The Little Things",
      romanticMessage: "My Mai Mwana, it's not just the big moments, but the little things that make me love you more each day. "
          "The way your eyes sparkle when you're happy, how you bite your lip when you're thinking, "
          "the sound of your voice when you say my name... these small things make up the symphony of my love for you. "
          "You are perfection in every detail. 💫",
      challenge: "✍️ Romantic Challenge: Write me a short love note about one little thing you love about us",
      color: Color(0xFFF8BBD0),
      icon: Icons.create,
      personalNote: "I cherish every word that comes from your heart",
    ),
    RomanticDay(
      day: 4,
      title: "Day 4: Growing Together",
      romanticMessage: "My dearest Paida, with you, I've discovered parts of myself I never knew existed. "
          "You inspire me to be better, to dream bigger, to love deeper. "
          "Together, we've grown in ways I never imagined possible. "
          "I see our future stretching out before us - full of love, laughter, and endless possibilities. "
          "You are my partner in every sense of the word. 🌹",
      challenge: "🎨 Creative Challenge: Draw or paint something that represents our future together",
      color: Color(0xFFF48FB1),
      icon: Icons.brush,
      personalNote: "I can't wait to see our future through your eyes",
    ),
    RomanticDay(
      day: 5,
      title: "Day 5: Heart's Whisper",
      romanticMessage: "My beautiful Paida, there are feelings so deep that words can barely capture them. "
          "When I look at you, I see my past, my present, and my future all in one beautiful soul. "
          "You are the answer to prayers I didn't even know I had. "
          "My heart beats only for you, my love. It always has, and it always will. 💕",
      challenge: "🎶 Romantic Challenge: Send me a voice note telling me what love means to you",
      color: Color(0xFFEC407A),
      icon: Icons.mic,
      personalNote: "I love hearing your voice, it's music to my ears",
    ),
    RomanticDay(
      day: 6,
      title: "Day 6: Almost There, My Love",
      romanticMessage: "My Mai Mwana, tomorrow is Valentine's Day, and my heart is overflowing with love for you. "
          "Every beat whispers your name, every thought leads back to you. "
          "I've been counting down these days not just to Valentine's, but to the moment I can ask you "
          "the most important question of my life. You are my always and forever. 💌",
      challenge: "💝 Preparatory Challenge: Take a photo of yourself holding something red (for love!)",
      color: Color(0xFFE91E63),
      icon: Icons.access_time,
      personalNote: "I'm counting down every second until I see you",
    ),
    RomanticDay(
      day: 7,
      title: "VALENTINE'S DAY 💘",
      romanticMessage: "My dearest, beautiful Paida, the day is finally here! "
          "My heart has been counting down every second to this moment. "
          "You are the most amazing person I've ever known - kind, beautiful, intelligent, and you have a heart of gold. "
          "Every day with you is a blessing, every moment a treasure. "
          "Today, on Valentine's Day, I want to ask you the question that's been in my heart from the moment I met you...",
      challenge: "💘 The Final Challenge: Are you ready for the question that will change our lives forever?",
      color: Color(0xFFC2185B),
      icon: Icons.favorite,
      personalNote: "My heart is yours, today and always",
      isValentinesDay: true,
    ),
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
              Color(0xFFFFEBEE),
              Color(0xFFFCE4EC),
              Color(0xFFF8BBD0),
            ],
          ),
        ),
        child: Column(
          children: [
            // Romantic header with personal touch
            Container(
              padding: EdgeInsets.only(top: 60, bottom: 30, left: 30, right: 30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFE91E63).withOpacity(0.9),
                    Color(0xFFFF4081).withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.favorite, color: Colors.white, size: 28),
                      SizedBox(width: 10),
                      Text(
                        '7 Days to Paida\'s Heart',
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Dancing Script',
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.favorite, color: Colors.white, size: 28),
                    ],
                  ),

                  SizedBox(height: 15),

                  Text(
                    'From Munashe to Mai Mwana 💖',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white.withOpacity(0.9),
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  SizedBox(height: 20),

                  Text(
                    '${7 - currentDay + 1} days until my heart asks its question',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.all(25),
                child: ListView.builder(
                  itemCount: romanticDays.length,
                  itemBuilder: (context, index) {
                    final day = romanticDays[index];
                    final isUnlocked = day.day <= currentDay;
                    final isCurrentDay = day.day == currentDay;

                    return _buildRomanticDayCard(day, isUnlocked, isCurrentDay, index);
                  },
                ),
              ),
            ),
          ],
        ),
      ),

      // Romantic floating action button
      floatingActionButton: currentDay < 7 ? FloatingActionButton.extended(
        onPressed: () {
          setState(() {
            currentDay++;
          });

          // Show romantic message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Day ${currentDay - 1} completed! I can\'t wait to see what you share today! 💖',
                style: TextStyle(fontSize: 16),
              ),
              backgroundColor: Color(0xFFE91E63),
              duration: Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        },
        icon: Icon(Icons.arrow_forward, color: Colors.white),
        label: Text(
          'Complete Today\'s Challenge',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Color(0xFFFF4081),
        elevation: 8,
      ) : null,
    );
  }

  Widget _buildRomanticDayCard(RomanticDay day, bool isUnlocked, bool isCurrentDay, int index) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isUnlocked ? () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    RomanticDayScreen(day: day),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position: Tween<Offset>(
                      begin: Offset(0, 1),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  );
                },
              ),
            );
          } : null,
          borderRadius: BorderRadius.circular(25),
          child: Container(
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: isUnlocked ? day.color : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(25),
              border: isCurrentDay
                  ? Border.all(color: Color(0xFFE91E63), width: 3)
                  : Border.all(color: Colors.transparent),
              boxShadow: [
                BoxShadow(
                  color: isCurrentDay
                      ? Colors.pink.withOpacity(0.3)
                      : Colors.grey.withOpacity(0.2),
                  blurRadius: isCurrentDay ? 20 : 10,
                  spreadRadius: isCurrentDay ? 3 : 1,
                ),
              ],
            ),
            child: Row(
              children: [
                // Day number with romantic design
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: isUnlocked
                        ? LinearGradient(
                      colors: [
                        Color(0xFFE91E63),
                        Color(0xFFFF4081),
                      ],
                    )
                        : LinearGradient(
                      colors: [
                        Colors.grey.shade400,
                        Colors.grey.shade500,
                      ],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: isUnlocked
                            ? Colors.pink.withOpacity(0.4)
                            : Colors.grey.withOpacity(0.3),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Center(
                    child: day.isValentinesDay
                        ? Text(
                      '💘',
                      style: TextStyle(fontSize: 32),
                    )
                        : Text(
                      '${day.day}',
                      style: TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 20),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day.title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: isUnlocked ? Color(0xFF880E4F) : Colors.grey.shade600,
                          fontFamily: 'Dancing Script',
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        isUnlocked
                            ? day.challenge.substring(0, min(day.challenge.length, 60)) + '...'
                            : 'Unlocks on Day ${day.day}',
                        style: TextStyle(
                          fontSize: 14,
                          color: isUnlocked ? Color(0xFFAD1457) : Colors.grey.shade500,
                          fontStyle: isUnlocked ? FontStyle.italic : FontStyle.normal,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                      SizedBox(height: 12),

                      if (isUnlocked)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isCurrentDay ? Icons.play_circle_filled : Icons.check_circle,
                                color: isCurrentDay ? Color(0xFFE91E63) : Color(0xFF4CAF50),
                                size: 18,
                              ),
                              SizedBox(width: 6),
                              Text(
                                isCurrentDay ? 'Today\'s Special Challenge' : 'Completed',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isCurrentDay ? Color(0xFFE91E63) : Color(0xFF4CAF50),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),

                if (isUnlocked && !isCurrentDay && !day.isValentinesDay)
                  Icon(
                    Icons.favorite,
                    color: Color(0xFFE91E63),
                    size: 30,
                  ),

                if (!isUnlocked)
                  Icon(
                    Icons.lock,
                    color: Colors.grey.shade500,
                    size: 30,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ======================= ROMANTIC DAY SCREEN =======================
class RomanticDayScreen extends StatelessWidget {
  final RomanticDay day;

  const RomanticDayScreen({required this.day});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              day.color,
              Color(0xFFFFEBEE),
            ],
          ),
        ),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 200,
              backgroundColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: Icon(Icons.arrow_back, color: Color(0xFF880E4F)),
                onPressed: () => Navigator.pop(context),
              ),
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        day.color.withOpacity(0.8),
                        day.color.withOpacity(0.4),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          day.icon,
                          size: 60,
                          color: Colors.white,
                        ),
                        SizedBox(height: 15),
                        Text(
                          day.title,
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontFamily: 'Dancing Script',
                            shadows: [
                              Shadow(
                                blurRadius: 10,
                                color: Colors.pinkAccent,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'From Munashe to Paida',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.9),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  children: [
                    // Romantic message in beautiful card
                    Container(
                      padding: EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.15),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.favorite, color: Color(0xFFE91E63), size: 24),
                              SizedBox(width: 10),
                              Text(
                                'A Letter to My Mai Mwana',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Color(0xFF880E4F),
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(Icons.favorite, color: Color(0xFFE91E63), size: 24),
                            ],
                          ),

                          SizedBox(height: 25),

                          Text(
                            day.romanticMessage,
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF4A148C),
                              height: 1.8,
                              fontFamily: 'Georgia',
                            ),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 20),

                          if (day.isValentinesDay)
                            Container(
                              margin: EdgeInsets.only(top: 20),
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Color(0xFFFFF3E0),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: Color(0xFFFF9800), width: 2),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.warning, color: Color(0xFFFF9800), size: 30),
                                  SizedBox(width: 15),
                                  Expanded(
                                    child: Text(
                                      'Today is the day, my love! My heart has been waiting for this moment.',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFE65100),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // Daily challenge with personal note
                    Container(
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFFE91E63).withOpacity(0.1),
                            Color(0xFFFF4081).withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: Color(0xFFE91E63).withOpacity(0.3), width: 2),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Color(0xFFE91E63),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  day.icon,
                                  color: Colors.white,
                                  size: 26,
                                ),
                              ),
                              SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Today\'s Special Challenge',
                                      style: TextStyle(
                                        fontSize: 22,
                                        color: Color(0xFF880E4F),
                                        fontWeight: FontWeight.w600,
                                        fontFamily: 'Dancing Script',
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Text(
                                      'For my Paida',
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Color(0xFFAD1457),
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          Text(
                            day.challenge,
                            style: TextStyle(
                              fontSize: 20,
                              color: Color(0xFFAD1457),
                              fontStyle: FontStyle.italic,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 15),

                          // Personal note from Munashe
                          Container(
                            padding: EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: Color(0xFFE91E63).withOpacity(0.2)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.lightbulb, color: Color(0xFFE91E63), size: 24),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    day.personalNote,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Color(0xFF7B1FA2),
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 25),

                          if (!day.isValentinesDay)
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'I can\'t wait to see what you share, my love! 💌',
                                      style: TextStyle(fontSize: 16),
                                    ),
                                    backgroundColor: Color(0xFF4CAF50),
                                    duration: Duration(seconds: 3),
                                  ),
                                );
                              },
                              icon: Icon(Icons.favorite_border, color: Colors.white),
                              label: Text(
                                'I Accept This Challenge',
                                style: TextStyle(fontSize: 18, color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFE91E63),
                                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 18),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 5,
                              ),
                            ),

                          if (day.isValentinesDay)
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RomanticProposalScreen(),
                                  ),
                                );
                              },
                              icon: Icon(Icons.favorite, color: Colors.white),
                              label: Text(
                                'Take Me to Your Question 💘',
                                style: TextStyle(fontSize: 20, color: Colors.white),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Color(0xFFC2185B),
                                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 8,
                              ),
                            ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),

                    // Romantic quote for Paida
                    Container(
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.format_quote, color: Color(0xFFE91E63), size: 40),
                          SizedBox(height: 10),
                          Text(
                            _getDailyQuote(day.day),
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFF7B1FA2),
                              fontStyle: FontStyle.italic,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 10),
                          Text(
                            '- For Paida, with all my love -',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFFE91E63),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            'Munashe 💘',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFC2185B),
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Dancing Script',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getDailyQuote(int day) {
    final quotes = [
      "Paida, you are the love of my life and my closest, truest friend. "
          "Every day with you is a blessing.",
      "My Mai Mwana, in you I've found the home my heart always searched for. "
          "You complete me in ways I never knew possible.",
      "To my beautiful Paida: I love you not only for what you are, but for what I am when I am with you.",
      "My love, if I had a flower for every time I thought of you, "
          "I could walk in my garden forever, just thinking of your smile.",
      "Paida, my heart beats only for you. It whispers your name with every pulse, "
          "and dreams of your smile with every beat.",
      "My Mai Mwana, you are the source of my joy, the center of my world, "
          "and the whole of my heart. I love you endlessly.",
      "To the woman who holds my heart: You are my today and all of my tomorrows. "
          "I love you more than words can express.",
    ];
    return quotes[(day - 1) % quotes.length];
  }
}

// ======================= ROMANTIC PROPOSAL SCREEN =======================
class RomanticProposalScreen extends StatefulWidget {
  @override
  _RomanticProposalScreenState createState() => _RomanticProposalScreenState();
}

class _RomanticProposalScreenState extends State<RomanticProposalScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _heartController;
  late Animation<double> _heartAnimation;
  bool _runAwayMode = false;
  Offset _noButtonPosition = Offset.zero;
  int _yesTapCount = 0;
  String _message = "My beautiful Paida, after 7 beautiful days of counting down to this moment...";
  List<String> _romanticPleas = [
    "My Mai Mwana, my heart has been waiting for this moment forever!",
    "Paida, you're the missing piece I've been searching for my whole life!",
    "Every beat of my heart whispers your name, my love!",
    "I promise to love you more with each passing day, my beautiful Paida!",
    "Say yes and make all my dreams come true, my love! 💖",
  ];

  @override
  void initState() {
    super.initState();

    _heartController = AnimationController(
      duration: Duration(milliseconds: 700),
      vsync: this,
    )..repeat(reverse: true);

    _heartAnimation = CurvedAnimation(
      parent: _heartController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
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
              Color(0xFFFF80AB),
              Color(0xFFF48FB1),
              Color(0xFFE91E63),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated hearts in background
            Positioned.fill(
              child: _AnimatedHeartsBackground(),
            ),

            Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Giant beating heart with names
                    AnimatedBuilder(
                      animation: _heartAnimation,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: 1.0 + _heartAnimation.value * 0.3,
                          child: Column(
                            children: [
                              Container(
                                width: 180,
                                height: 180,
                                decoration: BoxDecoration(
                                  gradient: RadialGradient(
                                    colors: [
                                      Colors.white,
                                      Color(0xFFFF4081),
                                      Color(0xFFE91E63),
                                    ],
                                  ),
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.pink.withOpacity(0.6),
                                      blurRadius: 40,
                                      spreadRadius: 15,
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  Icons.favorite,
                                  size: 100,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 15),
                              Text(
                                'Munashe 💖 Paida',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'Dancing Script',
                                  shadows: [
                                    Shadow(
                                      blurRadius: 5,
                                      color: Colors.pinkAccent,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 50),

                    // Romantic message
                    Container(
                      padding: EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.95),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.pink.withOpacity(0.4),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            _message,
                            style: TextStyle(
                              fontSize: 22,
                              color: Color(0xFF880E4F),
                              fontStyle: FontStyle.italic,
                              height: 1.6,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 25),

                          Text(
                            "PAIDA, WILL YOU BE MY VALENTINE? 💘",
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFE91E63),
                              fontFamily: 'Dancing Script',
                              shadows: [
                                Shadow(
                                  blurRadius: 5,
                                  color: Colors.pinkAccent.withOpacity(0.5),
                                ),
                              ],
                            ),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 15),

                          Text(
                            "Not just for today, but for all our tomorrows together",
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFFAD1457),
                              fontStyle: FontStyle.italic,
                            ),
                            textAlign: TextAlign.center,
                          ),

                          SizedBox(height: 10),

                          Text(
                            "From your Munashe, with all my heart",
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFC2185B),
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 60),

                    // YES button with multiple taps (7 for 7 days)
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _yesTapCount++;
                        });

                        if (_yesTapCount >= 7) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RomanticCelebrationScreen(),
                            ),
                          );
                        } else if (_yesTapCount == 1) {
                          setState(() {
                            _message = "Tap ${7 - _yesTapCount} more times to say YES with all your heart, my love! 💕";
                          });
                        } else if (_yesTapCount > 1) {
                          setState(() {
                            _message = "${7 - _yesTapCount} more taps to seal our love forever, my Mai Mwana! 💖";
                          });
                        }
                      },
                      icon: Icon(Icons.favorite, color: Colors.white, size: 30),
                      label: Text(
                        _yesTapCount == 0
                            ? 'YES! WITH ALL MY HEART'
                            : 'YES! (${_yesTapCount}/7) 💝',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF4CAF50),
                        padding: EdgeInsets.symmetric(horizontal: 50, vertical: 25),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        elevation: 15,
                        shadowColor: Colors.green.withOpacity(0.5),
                      ),
                    ),

                    SizedBox(height: 30),

                    // NO button (runs away)
                    if (!_runAwayMode)
                      ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            _runAwayMode = true;
                            final screenWidth = MediaQuery.of(context).size.width;
                            final screenHeight = MediaQuery.of(context).size.height;

                            _noButtonPosition = Offset(
                              Random().nextDouble() * (screenWidth - 120),
                              Random().nextDouble() * (screenHeight - 120),
                            );
                          });
                        },
                        icon: Icon(Icons.close, color: Colors.white),
                        label: Text(
                          'No (But my heart hopes you\'ll say yes)',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFF44336),
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // Runaway NO button
            if (_runAwayMode)
              AnimatedPositioned(
                duration: Duration(milliseconds: 500),
                left: _noButtonPosition.dx,
                top: _noButtonPosition.dy,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      final screenWidth = MediaQuery.of(context).size.width;
                      final screenHeight = MediaQuery.of(context).size.height;

                      _noButtonPosition = Offset(
                        Random().nextDouble() * (screenWidth - 120),
                        Random().nextDouble() * (screenHeight - 120),
                      );

                      if (_romanticPleas.isNotEmpty) {
                        _message = _romanticPleas.removeAt(0);
                      }
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                    decoration: BoxDecoration(
                      color: Color(0xFFF44336),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.run_circle, color: Colors.white, size: 24),
                        SizedBox(width: 10),
                        Text(
                          'No',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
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

class _AnimatedHeartsBackground extends StatefulWidget {
  @override
  __AnimatedHeartsBackgroundState createState() => __AnimatedHeartsBackgroundState();
}

class __AnimatedHeartsBackgroundState extends State<_AnimatedHeartsBackground>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  List<_FloatingHeart> hearts = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 20),
      vsync: this,
    )..repeat();

    final random = Random();
    for (int i = 0; i < 25; i++) {
      hearts.add(_FloatingHeart(
        x: random.nextDouble(),
        y: random.nextDouble(),
        size: random.nextDouble() * 25 + 15,
        speed: random.nextDouble() * 0.5 + 0.2,
      ));
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          painter: _FloatingHeartsPainter(hearts, _controller.value),
        );
      },
    );
  }
}

class _FloatingHeart {
  double x, y, size, speed;

  _FloatingHeart({
    required this.x,
    required this.y,
    required this.size,
    required this.speed,
  });
}

class _FloatingHeartsPainter extends CustomPainter {
  final List<_FloatingHeart> hearts;
  final double time;

  _FloatingHeartsPainter(this.hearts, this.time);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    for (var heart in hearts) {
      double x = heart.x * size.width;
      double y = (heart.y + time * heart.speed) % 1.0 * size.height;
      double pulse = (sin(time * 2 * pi * heart.speed) + 1) / 2;

      paint.color = Colors.white.withOpacity(0.1 + pulse * 0.15);

      // Draw heart shape
      final path = Path();
      path.moveTo(x, y + heart.size / 4);
      path.cubicTo(
        x, y - heart.size / 2.5,
        x + heart.size, y - heart.size / 2.5,
        x + heart.size, y + heart.size / 4,
      );
      path.cubicTo(
        x + heart.size, y + heart.size,
        x, y + heart.size,
        x, y + heart.size / 4,
      );

      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// ======================= ROMANTIC CELEBRATION =======================
class RomanticCelebrationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 2.0,
            colors: [
              Color(0xFFFF4081),
              Color(0xFFE91E63),
              Color(0xFFC2185B),
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Celebration animation
                Icon(
                  Icons.celebration,
                  size: 120,
                  color: Colors.yellow,
                ),

                SizedBox(height: 50),

                Text(
                  "YES! YOU SAID YES! 💖",
                  style: TextStyle(
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                    fontFamily: 'Dancing Script',
                    shadows: [
                      Shadow(
                        blurRadius: 20,
                        color: Colors.pink,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 10),

                Text(
                  'My beautiful Paida said YES!',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white.withOpacity(0.9),
                    fontStyle: FontStyle.italic,
                  ),
                ),

                SizedBox(height: 30),

                Container(
                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
                  ),
                  child: Column(
                    children: [
                      Text(
                        "My heart is bursting with joy, my Mai Mwana!",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 20),

                      Text(
                        "Paida, my love, you've just made me the happiest man in the world. "
                            "This Valentine's Day will forever be etched in my heart as the day "
                            "you said yes to being mine. I promise to cherish you, adore you, "
                            "protect you, and love you more with each passing day. "
                            "Thank you for choosing me, for trusting me with your heart. "
                            "I will spend every day making sure you never regret that choice. 💕",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white.withOpacity(0.95),
                          height: 1.8,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 30),

                      Text(
                        "Forever Yours,",
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.yellow,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Dancing Script',
                        ),
                      ),

                      Text(
                        "Munashe 💘",
                        style: TextStyle(
                          fontSize: 28,
                          color: Colors.yellow,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Dancing Script',
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 50),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      icon: Icon(Icons.replay, color: Colors.white),
                      label: Text('Relive Our Journey'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white.withOpacity(0.2),
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                      ),
                    ),

                    SizedBox(width: 20),

                    ElevatedButton.icon(
                      onPressed: () {
                        // In a real app, this would share
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Paida said YES to being my Valentine! 💘'),
                            backgroundColor: Color(0xFFE91E63),
                            duration: Duration(seconds: 3),
                          ),
                        );
                      },
                      icon: Icon(Icons.share, color: Colors.white),
                      label: Text('Share Our Love'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink[700],
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ======================= DATA MODELS =======================
class RomanticDay {
  final int day;
  final String title;
  final String romanticMessage;
  final String challenge;
  final Color color;
  final IconData icon;
  final String personalNote;
  final bool isValentinesDay;

  RomanticDay({
    required this.day,
    required this.title,
    required this.romanticMessage,
    required this.challenge,
    required this.color,
    required this.icon,
    required this.personalNote,
    this.isValentinesDay = false,
  });
}