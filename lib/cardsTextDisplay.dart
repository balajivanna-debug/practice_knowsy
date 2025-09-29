// IMPORTANT: This implementation uses a Singleton (TopicsData.instance) to get its data.
// As discussed, this approach is NOT RECOMMENDED for web apps using go_router
// because it will fail if the user refreshes the page or navigates here from a bookmark.
// The recommended method is to pass data using go_router's 'extra' parameter.

import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:math' as math;
import 'dart:html' as html;
import 'dart:async';
import 'dart:convert';
import 'package:Knowsy/topics_data.dart'; // Make sure to import your Singleton

class cardsTextDisplay extends StatelessWidget {

  const cardsTextDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    
    return const Frame25();
  }
}

class Frame25 extends StatefulWidget {
  
  const Frame25({super.key});

  @override
  State<Frame25> createState() => _Frame25State();
}

class _Frame25State extends State<Frame25> with SingleTickerProviderStateMixin {

  // Local state variables to hold the data retrieved from the Singleton
  late String _topicTitle;
  late List<String> _options;

  late PageController _pageController;
  late final AnimationController _flipAnimationController;
  late final Animation<double> _flipAnimation;
  final Duration _flipDuration = const Duration(milliseconds: 700);

  static const double _minScale = 0.750;
  static const double _maxScale = 1;
  static const double _scaleFactorPerPage = 0.30;
  static const double _verticalLift = 0.0;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();

    // The widget fetches its own data from the Singleton upon initialization.
    final parentData = TopicsData.instance;
    _topicTitle = parentData.currentTopic ?? "Topic Not Found";
    _options = parentData.currentOptions ?? [];

    print("--- Data Received in cardsTextDisplay ---");
    print("Topic Title: $_topicTitle");
    print("Options: $_options");

    // Save the retrieved state to the browser's history API
    html.window.history.replaceState(
      {
        "topicTitle": _topicTitle,
        "options": jsonEncode(_options),
      },
      '',
      html.window.location.href,
    );

    // Initialize controllers and animations
    _pageController = PageController(viewportFraction: 1, initialPage: 0);
    _flipAnimationController = AnimationController(
      vsync: this,
      duration: _flipDuration,
    );

    _flipAnimationController.value = 1.0;
    _flipAnimation = Tween<double>(begin: 0, end: math.pi).animate(
      CurvedAnimation(
        parent: _flipAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        _flipAnimationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _flipAnimationController.dispose();
    super.dispose();
  }

@override
 void didChangeDependencies() {
   super.didChangeDependencies();
   // This part handles restoring state when using browser back/forward buttons
   final savedState = html.window.history.state;

   if (savedState != null && savedState is Map) {
     try {
       final savedTitle = savedState['topicTitle'] as String?;
       final savedOptionsRaw = savedState['options'];

       // ❗ Only update the state IF valid data was found in the history.
       if (savedTitle != null) {
         final List<String> restoredOptions;
         if (savedOptionsRaw is String) {
           restoredOptions = List<String>.from(jsonDecode(savedOptionsRaw) as List<dynamic>);
         } else if (savedOptionsRaw is List) {
           restoredOptions = savedOptionsRaw.map((e) => e.toString()).toList();
         } else {
           restoredOptions = [];
         }

         // Now, call setState only when you have data to restore.
         setState(() {
           _topicTitle = savedTitle; // No need for the null-check fallback here.
           _options = restoredOptions;
         });
       }
     } catch (e) {
       debugPrint("Error restoring state: $e");
       // You might not need to set a default state here,
       // as initState has already handled the initial setup.
     }
   }
 }

  double _calculateScale(double page, int index) {
    final double distance = (page - index).abs();
    final double adjusted = pow(distance, 2).toDouble();
    final double raw = _maxScale - (adjusted * _scaleFactorPerPage);
    return raw.clamp(_minScale, _maxScale);
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 1000,
              color: const Color(0x4989B8DF),
              child: SingleChildScrollView(
                child: Stack(
                  children: [
                    Center(
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Column(
                          children: [
                            const SizedBox(height: 69),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  'Knowsy Time!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.w400,
                                    height: 1,
                                    fontFamily: 'Slackey-Regular',
                                    foreground: Paint()
                                      ..style = PaintingStyle.stroke
                                      ..strokeWidth = 1
                                      ..color = Colors.black,
                                  ),
                                ),
                                const Text(
                                  'Knowsy Time!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w400,
                                    height: 1,
                                    fontFamily: 'Slackey-Regular',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14.0,
                              ),
                              child: SizedBox(
                                height: 24,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Text(
                                      'Match the vibe!',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                        height: 1.5,
                                        fontFamily: 'AnnieUseYourTelescope-Regular',
                                        foreground: Paint()
                                          ..style = PaintingStyle.stroke
                                          ..strokeWidth = 1
                                          ..color = Colors.black,
                                      ),
                                    ),
                                    const Text(
                                      'Match the vibe!',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                        height: 1.5,
                                        fontFamily: 'AnnieUseYourTelescope-Regular',
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 29),
                            Center(
                              child: SizedBox(
                                height: isMobile ? 485 : 567,
                                child: PageView.builder(
                                  controller: _pageController,
                                  itemCount: 1,
                                  padEnds: true,
                                  onPageChanged: (idx) => setState(() => _currentPage = idx),
                                  itemBuilder: (context, index) {
                                    return Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        AnimatedBuilder(
                                          animation: _pageController,
                                          builder: (context, child) {
                                            double page = _pageController.hasClients ? (_pageController.page ?? 0.0) : 0.0;
                                            final double scale = _calculateScale(page, index);
                                            final double translateY = (_maxScale - scale) * _verticalLift;
                                            return Transform.translate(
                                              offset: Offset(0, translateY - 20),
                                              child: Transform.scale(
                                                scale: scale,
                                                alignment: Alignment.center,
                                                child: child,
                                              ),
                                            );
                                          },
                                          child: _buildFlippableCard(context),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                            Center(
                              child: SizedBox(
                                width: 310,
                                height: 50,
                                child: RawMaterialButton(
                                  onPressed: () {
                                    html.window.history.back();
                                  },
                                  fillColor: const Color(0xFFFCC902),
                                  elevation: 8,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                  child: Stack(
                                    alignment: Alignment.center,
                                    children: [
                                      Text(
                                        "Back to topic deck",
                                        style: TextStyle(
                                          fontSize: 21,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Slackey-Regular",
                                          foreground: Paint()
                                            ..style = PaintingStyle.stroke
                                            ..strokeWidth = 0.1
                                            ..color = Colors.black,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      const Text(
                                        "Back to topic deck",
                                        style: TextStyle(
                                          fontSize: 21,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: "Slackey-Regular",
                                          color: Colors.black,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 70),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      left: 16,
                      child: SizedBox(
                        width: 50,
                        height: 50,
                        child: Image.asset("assets/introPage/knowsylogo.png", fit: BoxFit.contain),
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

  Widget _buildFlippableCard(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    return Padding(
      padding: EdgeInsets.only(top: isMobile ? 50.0 : 20, bottom: isMobile ? 25.0 : 15.0),
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (context, _) {
          final isFrontVisible = _flipAnimation.value < (math.pi / 2);
          final matrix = Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(_flipAnimation.value);

          return Transform(
            transform: matrix,
            alignment: Alignment.center,
            child: isFrontVisible
                ? _buildCardFront(context)
                : Transform(
                    transform: Matrix4.identity()..rotateY(math.pi),
                    alignment: Alignment.center,
                    child: _buildCardBack(context),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildCardFront(BuildContext context) {
    final bool isNarrow = MediaQuery.of(context).size.width < 1000;
    final bool isMobile = MediaQuery.of(context).size.width < 537;

    final List<Map<String, dynamic>> rowStyles = [
      {"image": "assets/introPage/Rectangle.png", "imgWidth": isMobile ? 19.0 : 20.08, "imgHeight": isMobile ? 19.0 : 19.2, "fontSize": isMobile ? 22.0 : 25.74},
      {"image": "assets/introPage/fullSphere.png", "imgWidth": isMobile ? 22.0 : 24.8, "imgHeight": isMobile ? 22.0 : 23.8, "fontSize": isMobile ? 22.0 : 25.74},
      {"image": "assets/introPage/Polygon.png", "imgWidth": isMobile ? 23.0 : 25.8, "imgHeight": isMobile ? 23.0 : 25.8, "fontSize": isMobile ? 22.0 : 25.74},
      {"image": "assets/introPage/RectangleRotated.png", "imgWidth": isMobile ? 26.0 : 27.3, "imgHeight": isMobile ? 26.0 : 27.3, "fontSize": isMobile ? 22.0 : 25.74},
      {"image": "assets/introPage/halfSphere.png", "imgWidth": isMobile ? 24.0 : 26.4, "imgHeight": isMobile ? 24.0 : 26.4, "fontSize": isMobile ? 22.0 : 25.74},
    ];

    final List<Map<String, dynamic>> rowItems = [];
    for (int i = 0; i < 5; i++) {
      rowItems.add({
        ...rowStyles[i],
        "text": (_options.length > i) ? _options[i] : "Option ${i + 1}",
      });
    }

    final List<Color> bgColors = [const Color(0xFF89B8DF), const Color(0xFFFCC902), const Color(0xFFE9A6E5), const Color(0xFF84D2B8), const Color(0xFFEE918B)];

    return Container(
      height: isMobile ? 400 : (isNarrow ? 483 : 483),
      width: isMobile ? 294 : (isNarrow ? 354.4 : 354.4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(isMobile ? 16 : 29),
        color: Colors.white,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(isMobile ? 16 : 29),
        child: Stack(
          children: [
            Image.asset('assets/introPage/whitePaper.png', fit: BoxFit.cover, width: 294, height: 400),
            Transform.translate(offset: const Offset(0, -29), child: Image.asset('assets/introPage/backPaper.png', fit: BoxFit.contain, width: 391, height: isMobile ? 160 : 184.7)),
            Transform.translate(
              offset: Offset(isMobile ? 200 : 229, isMobile ? 75 : 93),
              child: Transform.rotate(angle: 0.04 * math.pi / 180, child: Image.asset('assets/mainDart_File/sfety_Pin.png', fit: BoxFit.cover, width: isMobile ? 90.43 : 124, height: isMobile ? 49.7 : 60)),
            ),
            Positioned(
              top: isMobile ? 15 : 12,
              left: 28,
              right: 28,
              child: SizedBox(
                width: 328,
                height: isMobile ? 78 : 108,
                child: Center(
                  child: Text(
                    _topicTitle,
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: isMobile ? 21 : 22.5, fontWeight: FontWeight.bold, color: Colors.black, fontFamily: 'Slackey-Regular', height: 1.3),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Transform.translate(
                offset: Offset(0, isMobile ? 105 : 131),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double rowWidth = isMobile ? 228 : 276;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: rowItems.asMap().entries.map((entry) {
                        final int rowIndex = entry.key;
                        final row = entry.value;

                        return Padding(
                          padding: EdgeInsets.only(bottom: isMobile ? 12.0 : 13.46),
                          child: Center(
                            child: Container(
                              width: rowWidth,
                              height: isMobile ? 42 : 48.8,
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                              decoration: BoxDecoration(color: bgColors[rowIndex % bgColors.length], borderRadius: BorderRadius.circular(40)),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(left: isMobile ? 2.0 : 8.0, bottom: 2.0),
                                    child: SizedBox(width: row['imgWidth'], height: row['imgHeight'], child: ClipRRect(child: Image.asset(row['image'], fit: BoxFit.contain))),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Stack(
                                      alignment: Alignment.centerLeft,
                                      children: [
                                        Text(row['text'], style: TextStyle(fontSize: row['fontSize'], fontFamily: 'AnnieUseYourTelescope-Regular', foreground: Paint()..style = PaintingStyle.stroke..strokeWidth = 1..color = Colors.black), maxLines: 2, overflow: TextOverflow.ellipsis),
                                        Text(row['text'], style: TextStyle(color: Colors.black, fontSize: row['fontSize'], fontFamily: 'AnnieUseYourTelescope-Regular'), maxLines: 2, overflow: TextOverflow.ellipsis),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(BuildContext context) {
    final bool isNarrow = MediaQuery.of(context).size.width < 1000;
    final bool isMobile = MediaQuery.of(context).size.width < 537;

    double cardWidth = isMobile ? 294 : (isNarrow ? 354.4 : 354.4);
    double cardHeight = isMobile ? 400 : (isNarrow ? 483 : 483);

    return Container(
      height: cardHeight,
      width: cardWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF89B8DF),
        boxShadow: const [BoxShadow(blurRadius: 12, offset: Offset(0, 8), color: Colors.black45)],
      ),
      child: Center(
        child: SizedBox(
          width: cardWidth / 2,
          height: cardHeight / 3,
          child: Image.asset('assets/mainDart_File/knowsyLogo3.png', fit: BoxFit.contain),
        ),
      ),
    );
  }
}