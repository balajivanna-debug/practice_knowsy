import 'package:Knowsy/LaunchCardScreen.dart';
import 'package:Knowsy/cardsTextDisplay.dart';
import 'package:Knowsy/dualScreenCardsTextDisp.dart';
import 'package:Knowsy/topic_deck.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_database/firebase_database.dart';
import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:Knowsy/PrivacyPolicyPage.dart';
import 'package:Knowsy/TermsOfServicePage.dart';
import 'package:Knowsy/config/app_config.dart';
import 'package:go_router/go_router.dart';
import 'package:url_strategy/url_strategy.dart';
import 'package:Knowsy/footer_section.dart';

// import 'package:wakelock_plus/wakelock_plus.dart';
// import 'package:screen_brightness/screen_brightness.dart';
// import 'package:flutter/foundation.dart' show kIsWeb;
// import 'package:universal_html/html.dart' as html;

final FirebaseAnalytics analytics = FirebaseAnalytics.instance;

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const LandingPage1Sleazy()),
    GoRoute(
      path: '/privacypolicy',
      builder: (context, statprivacypolicye) => const PrivacyPolicyPage(),
    ),
    GoRoute(
      path: '/terms',
      builder: (context, state) => const TermsOfServicePage(),
    ),
    GoRoute(
      path: '/cards/launch',
      builder: (context, state) => const LaunchCardScreen(),
    ),
    GoRoute(
      path: '/cards/launch/topicdeck',
      builder: (context, state) => const topic_deck(),
    ),
    GoRoute(
      path: '/cards/launch/topicdeck/topiccard',
      builder: (context, state) => const cardsTextDisplay(),
    ),
    GoRoute(
      path: '/cards/launch/topicdeck/topiccards',
      builder: (context, state) {
        final uri = state.uri;
        final indexStr = uri.queryParameters['initialTopicIndex'];
        final index = int.tryParse(indexStr ?? '0') ?? 0;
        return DualScreenCardsTextDisp(
          initialTopicIndex: index,
        );
      },
    ),
  ],
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setPathUrlStrategy();
  // WakelockPlus.enable();
  // await ScreenBrightness.instance.setApplicationScreenBrightness(1.0);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(
    //   title: 'Knowsy',
    //   debugShowCheckedModeBanner: false,
    //   theme: ThemeData(
    //     colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
    //     useMaterial3: true,
    //   ),
    //   initialRoute: '/',
    //   routes: {
    //     '/': (context) => const LandingPage1Sleazy(),
    //     '/policy/privacy': (context) => const PrivacyPolicyPage(),
    //     '/policy/terms': (context) => const TermsOfServicePage(),
    //     '/cards/gameLaunch': (context) => const LaunchCardScreen(),
    //     '/cards/gameLaunch/topics': (context) => const topic_deck(),
    //     '/cards/gameLaunch/topics/items': (context) => const cardsTextDisplay( topicTitle:
    //                                                           "topicTitle",
    //                                                       options: ["options"],),
    //   },
    // );

    return MaterialApp.router(
      title: 'Knowsy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

// @override
// Widget build(BuildContext context) {
//   return MaterialApp.router(
//     title: 'Knowsy',
//     debugShowCheckedModeBanner: false,
//     theme: ThemeData.dark(), // keeping your old dark theme
//     routerConfig: GoRouter(
//       initialLocation: '/', // equivalent to initialRoute
//       routes: [
//         GoRoute(
//           path: '/',
//           builder: (context, state) => const LandingPage1Sleazy(),
//         ),
//         GoRoute(
//           path: '/privacy',
//           builder: (context, state) => const PrivacyPolicyPage(),
//         ),
//         GoRoute(
//           path: '/terms',
//           builder: (context, state) => const TermsOfServicePage(),
//         ),
//       ],
//     ),
//   );
//  }
// }

class SwingingLogo extends StatefulWidget {
  const SwingingLogo({super.key});

  @override
  _SwingingLogoState createState() => _SwingingLogoState();
}

class _SwingingLogoState extends State<SwingingLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  // bool _audioPlayed = false;

  @override
  void initState() {
    super.initState();

    analytics.logEvent(name: 'landing_page_opened');

    _controller = AnimationController(
      duration: Duration(milliseconds: 700),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 0.038,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    if (!AppConfigAccess.isTesting) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 1000;
        final bool isMobile = constraints.maxWidth < 537;
        return Align(
          alignment: Alignment.topRight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: isMobile ? -290 : -175,
                right: isMobile ? -10 : -15,
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: _animation.value + 0.19,
                      alignment: Alignment.topLeft,
                      child: child,
                    );
                  },

                  child: Container(
                    width: isMobile
                        ? 195
                        : isNarrow
                        ? 230
                        : 285,
                    height: isMobile
                        ? 195
                        : isNarrow
                        ? 230
                        : 285,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/mainDart_File/blurBG.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Transform.translate(
                      offset: Offset(
                        isMobile
                            ? 14
                            : isNarrow
                            ? 16
                            : 20,
                        isMobile
                            ? 7
                            : isNarrow
                            ? 8
                            : 10,
                      ),
                      child: Transform.rotate(
                        angle: 0.25,
                        child: SizedBox(
                          width: isMobile
                              ? 195
                              : isNarrow
                              ? 230
                              : 285,
                          height: isMobile
                              ? 195
                              : isNarrow
                              ? 230
                              : 285,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Stroke
                              Text(
                              isMobile
                                  ? 'For all family, friends\nand frenemies!\nUp to 6 players!'
                                  : 'For all family,\nfriends and\nfrenemies!\nUp to 6 players!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isMobile
                                      ? 14
                                      : isNarrow
                                      ? 15
                                      : 19,
                                  fontFamily: 'AnnieUseYourTelescope-Regular',
                                  fontWeight: FontWeight.w500,
                                  height: isMobile
                                      ? 1.7
                                      : isNarrow
                                      ? 1.8
                                      : 2,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 0.4
                                    ..color = Colors.black,
                                ),
                              ),
                              // Fill
                              Text(
                              isMobile
                                  ? 'For all family, friends\nand frenemies!\nUp to 6 players!'
                                  : 'For all family,\nfriends and\nfrenemies!\nUp to 6 players!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isMobile
                                      ? 14
                                      : isNarrow
                                      ? 15
                                      : 19,
                                  fontFamily: 'AnnieUseYourTelescope-Regular',
                                  fontWeight: FontWeight.w500,
                                  height: isMobile
                                      ? 1.7
                                      : isNarrow
                                      ? 1.8
                                      : 2,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              Positioned(
                top: isMobile
                    ? -280
                    : isNarrow
                    ? -166
                    : -162,
                right: isMobile
                    ? 79
                    : isNarrow
                    ? 90
                    : 120,
                child: Image.asset(
                  'assets/mainDart_File/sfety_Pin.png',
                  // fit: BoxFit.contain,
                  width: isMobile
                      ? 80
                      : isNarrow
                      ? 95
                      : 110,
                  height: isMobile
                      ? 80
                      : isNarrow
                      ? 95
                      : 110,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class KnowsyLogo extends StatefulWidget {
  const KnowsyLogo({super.key});

  @override
  _KnowsyLogoState createState() => _KnowsyLogoState();
}

class _KnowsyLogoState extends State<KnowsyLogo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // int _focusedIndex = 0;
  int _focusedIndex = -1;
  List<bool> _isImageVisible = [];

  final List<String> _imagePaths = [
    'assets/mainDart_File/redLoveLogo.png',
    'assets/mainDart_File/starLogo.png',
    'assets/mainDart_File/pinkLoveLogo.png',
    'assets/mainDart_File/goldenflower.png',
    'assets/mainDart_File/greenflower.png',
  ];

  @override
  void initState() {
    super.initState();

    _isImageVisible = List.filled(_imagePaths.length, false);
    _controller = AnimationController(
      duration: const Duration(milliseconds: 80),
      vsync: this,
    );

    _startAutoCycle();
  }

  Future<void> _startAutoCycle() async {
    await Future.delayed(const Duration(seconds: 2)); // initial wait

    for (int i = 0; i < _imagePaths.length; i++) {
      if (!mounted) return;

      setState(() {
        _isImageVisible[i] = true;
        _focusedIndex = -1; // temporarily clear focus
      });

      await Future.delayed(const Duration(milliseconds: 100));

      await _controller.forward();
      setState(() {
        _focusedIndex = i;
      });
      _controller.reset();

      await Future.delayed(const Duration(milliseconds: 250));
    }

    setState(() {
      _focusedIndex = -1;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isNarrow = constraints.maxWidth < 1000;
        final bool isMobile = constraints.maxWidth < 537;
        final double imageWidth = isMobile
            ? 350
            : isNarrow
            ? 480
            : 930.41;
        final double imageHeight = isMobile
            ? 220
            : isNarrow
            ? 180.65
            : 280.41;

        return Center(
          child: Transform.translate(
            offset: Offset(
              0,
              isMobile
                  ? -166
                  : isNarrow
                  ? -133
                  : -123,
            ),
            child: SizedBox(
              width: imageWidth,
              height: imageHeight + 60, // Extra space for bottom text
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Static background text image
                  Positioned.fill(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                        width: imageWidth,
                        height: imageHeight,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage(
                              'assets/mainDart_File/knowsyText.png',
                            ),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  ),

                  ..._imagePaths
                      .asMap()
                      .entries
                      .map((entry) {
                        final index = entry.key;
                        final path = entry.value;

                        final shouldShow = _isImageVisible[index];
                        final isFocused = index == _focusedIndex;

                        if (!shouldShow) return const SizedBox.shrink();

                        final offsetY = isFocused ? 8.0 : 0.0;
                        final offsetX = isFocused ? 3.0 : 0.0;

                        return Positioned.fill(
                          child: Align(
                            alignment: Alignment.topCenter,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              transform: Matrix4.identity()
                                ..translate(offsetX, offsetY),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  if (isFocused)
                                    Transform.translate(
                                      offset: const Offset(0, 6),
                                      child: ImageFiltered(
                                        imageFilter: ImageFilter.blur(
                                          sigmaX: 4,
                                          sigmaY: 4,
                                        ),
                                        child: ColorFiltered(
                                          colorFilter: const ColorFilter.mode(
                                            Colors.black54,
                                            BlendMode.srcIn,
                                          ),
                                          child: Image.asset(
                                            path,
                                            width: imageWidth,
                                            height: imageHeight,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                    ),
                                  Image.asset(
                                    path,
                                    width: imageWidth,
                                    height: imageHeight,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      })
                      .toList()
                      .reversed,

                  // Label text below
                  Positioned(
                    bottom: isMobile
                        ? 110
                        : isNarrow
                        ? 75
                        : 70,
                    right: isMobile
                        ? 10
                        : isNarrow
                        ? 25
                        : 50,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          'For Friends and Family',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isMobile
                                ? 11
                                : isNarrow
                                ? 14
                                : 20,
                            fontFamily: 'AnnieUseYourTelescope-Regular',
                            fontWeight: FontWeight.w500,
                            height: 1,
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = isMobile
                                  ? 0.6
                                  : isNarrow
                                  ? 0.7
                                  : 0.8
                              ..color = Colors.black,
                          ),
                        ),
                        Text(
                          'For Friends and Family',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isMobile
                                ? 11
                                : isNarrow
                                ? 14
                                : 20,
                            fontFamily: 'AnnieUseYourTelescope-Regular',
                            fontWeight: FontWeight.w500,
                            height: 1,
                            color: Colors.black,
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
      },
    );
  }
}

/// A reusable button that scrolls [controller] to [offsetY] when tapped.
class ScrollToButton extends StatelessWidget {
  final ScrollController controller;
  final double offsetY;
  final Widget child;
  final Duration duration;
  final Curve curve;

  const ScrollToButton({
    super.key,
    required this.controller,
    required this.offsetY,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.curve = Curves.easeInOut,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        controller.animateTo(offsetY, duration: duration, curve: curve);
      },
      child: child,
    );
  }
}

class LandingPage1Sleazy extends StatefulWidget {
  const LandingPage1Sleazy({super.key});

  @override
  _LandingPage1SleazyState createState() => _LandingPage1SleazyState();
}

class _LandingPage1SleazyState extends State<LandingPage1Sleazy> {
  final ScrollController _scrollController = ScrollController();

  // static const double _sectionHeight =
  //     1300.0; // adjust to your container height

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(int index) {
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    double offset;

    switch (index) {
      case 0:
        offset = 0; // Top of the page
        break;
      case 1:
        offset = isMobile ? 1819 : 1630; // 1st section
        break;
      default:
        offset = 0; // Fallback
    }

    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar automatically stays fixed at the top of the screen.
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(56.0),
        child: AppBar(
          backgroundColor: const Color(0xFF89B8DF),
          elevation: 0,
          automaticallyImplyLeading: false,
          title: LayoutBuilder(
            builder: (context, constraints) {
              final bool isMobile = constraints.maxWidth < 537;

              return Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: isMobile
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  // 1. Logo
                  Padding(
                    padding: EdgeInsets.only(
                      left: isMobile ? 12.0 : 0.0,
                      top: isMobile ? 6.0 : 4.7,
                      // bottom: isMobile ? 6.0 : 9.0,
                    ),
                    child: Container(
                      width: isMobile ? 34.0 : 49.0,
                      height: isMobile ? 34.0 : 49.0,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/mainDart_File/knowsyLogo.png',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  // 2. Space between logo and nav
                  SizedBox(width: isMobile ? 20.0 : 20.0),

                  // 3. Navigation Buttons
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Home Page Button
                      TextButton(
                        onPressed: () => _scrollToSection(0),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Home Page',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isMobile ? 12 : 14,
                            fontFamily: 'Slackey-Regular',
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                          ),
                        ),
                      ),

                      // Space between buttons
                      SizedBox(width: isMobile ? 12.0 : 20.0),

                      // How to Play Button
                      SizedBox(
                        width: isMobile ? 125.0 : 127.0,
                        child: TextButton(
                          onPressed: () => _scrollToSection(1),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'How to Play',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isMobile ? 12 : 14,
                              fontFamily: 'Slackey-Regular',
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 1000;
              final isGreater =
                  constraints.maxWidth < 1200 && constraints.maxWidth >= 1000;
              bool isMobile = constraints.maxWidth < 537;

              print(
                'isNarrowTech: $isNarrow, maxWidthTech: ${constraints.maxWidth}',
              );

              //               // left is after becoming small.
              //               final containerHeight = isMobile
              //                   ? 4169 + 330 + 207 + 263 + 135
              //                   : isNarrow
              //                   ? 4169 + 65
              //                   : 4169 - 393;
              // final double height1 = isMobile ? 787 : 700;
              // final double height2 = isMobile ? 1200 : 870;
              // final double height0 =
              //                                         isNarrow && isMobile
              //                                         ? 1300
              //                                         : isNarrow
              //                                         ? 1200.26
              //                                         : isMobile
              //                                         ? 1300.26
              //                                         : 830;
              // final double height3 = isMobile ? 544 : 400;
              // final double height4 = isMobile ? 525 : 375;
              // final double height5 = isMobile ? 280 : 1196;
              // final double height6 = isNarrow && isMobile
              //                                           ? 746
              //                                           : isNarrow
              //                                           ? 850.00 - 162
              //                                           : isMobile
              //                                           ? 746
              //                                           : 600;
              // final usedHeight = height0 + height1 + height2 + height3 + height4 + height5;
              // final lastContainerHeight = containerHeight - usedHeight;

              final double height0 = isNarrow && constraints.maxWidth < 500
                  ? 1250 - 80
                  : isNarrow
                  ? 1150.26
                  : constraints.maxWidth < 500
                  ? 1250 - 80
                  : 830;

              final double height1 = isMobile ? 607  : 700;
              final double height2 = isMobile ? 1200 : 870;
              final double height3 = isNarrow && isMobile
                  ? 544
                  : isNarrow
                  ? 504
                  : isMobile
                  ? 544
                  : 400;
              final double height4 = isMobile ? 525 : 375;

              // Sum of the containers
              final double containerHeight = height0 + height1 + height2 + height3 + height4;

              return Column(
                children: [
                  Container(
                    color: Color(0xFFFFFFFF).withOpacity(1),

                    width: double.infinity,
                    height: containerHeight.toDouble(),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 0,

                          child: Container(
                            width: double.infinity,
                            height: containerHeight.toDouble(),

                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: double.infinity,
                                  // height: isMobile ? 787: 700,
                                  height: height1,
                                  clipBehavior: Clip.antiAlias,

                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFAFAFA),
                                  ),
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.center,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile ? 260 : 160,
                                          ),
                                          child: KnowsyLogo(),
                                        ),
                                      ),

                                      // Align(
                                      //   alignment: Alignment.topCenter,
                                      //   child: Padding(
                                      //     padding: const EdgeInsets.only(
                                      //       top: 132.48,
                                      //     ),
                                      //     child: Container(
                                      //       transform: Matrix4.identity()
                                      //         ..translate(
                                      //           isMobile ? -86.5 : -115.0,
                                      //              isMobile ? 140 : 0.0,
                                      //         )
                                      //         ..rotateZ(
                                      //           isMobile ? -0.52 : -0.32,
                                      //         ),
                                      //       width: isMobile ? 122.39 : 139.39,
                                      //       height: isMobile ? 122.39 : 139.39,

                                      //       decoration: BoxDecoration(
                                      //         image: DecorationImage(
                                      //           image: AssetImage(
                                      //             'assets/mainDart_File/sfety_Pin.png',
                                      //           ),
                                      //           fit: BoxFit.cover,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),

                                      //                            Align(alignment: Alignment.topCenter,
                                      // child: Padding(
                                      //     padding: const EdgeInsets.only(top: 237),

                                      //                               // left: 0,
                                      //                               // top: 203,

                                      //                               child: Container(
                                      //                                 //  color: Colors.blue,
                                      //                                 transform: Matrix4.identity()..translate(0.0, 0.0)..rotateZ(0.19),
                                      //                                 width: 455.41,
                                      //                                 height: 455.41,
                                      //                                 decoration: BoxDecoration(
                                      //                                   image: DecorationImage(
                                      //                                     image: AssetImage('assets/mainDart_File/SleazyLogo.png'),
                                      //                                     fit: BoxFit.cover,
                                      //                                   ),
                                      //                                 ),
                                      //                               ),
                                      //                             ),
                                      //                            ),
                                      // Align(
                                      //   alignment: Alignment.topCenter,
                                      //   child: Padding(
                                      //     padding: const EdgeInsets.only(
                                      //       top: 317.19,
                                      //     ),

                                      //     child: SizedBox(
                                      //       width: 480.77,
                                      //       height: 417.93,
                                      //       child: Transform(
                                      //         transform: Matrix4.identity()
                                      //           ..translate(
                                      //             isMobile ? 47.5 : -17.3,
                                      //             isMobile ? 140 : 0.0,
                                      //           )
                                      //           ..rotateZ(
                                      //             isMobile ? 0.1 : 0.13,
                                      //           ),
                                      //         child: Stack(
                                      //           // <--- Wrap the Text with a Stack
                                      //           children: <Widget>[
                                      //             // Text for the STROKE (outline) - drawn first
                                      //             // Text(
                                      //             //   'NOT YOUR \nGRANDMA’S BOARD \nGAME',
                                      //             //   style: TextStyle(
                                      //             //     fontSize: isMobile
                                      //             //         ? 27
                                      //             //         : 29,
                                      //             //     fontWeight:
                                      //             //         FontWeight.w500,
                                      //             //     fontFamily:
                                      //             //         'ReenieBeanie-Regular',
                                      //             //     fontStyle:
                                      //             //         FontStyle.normal,
                                      //             //     height: 1,
                                      //             //     // Apply the stroke using foreground
                                      //             //     foreground: Paint()
                                      //             //       ..style = ui
                                      //             //           .PaintingStyle
                                      //             //           .stroke // Set to stroke style
                                      //             //       ..strokeWidth = isMobile
                                      //             //           ? 1.3
                                      //             //           : 0.7 // 1px stroke width
                                      //             //       ..color = const Color(
                                      //             //         0xFFFFFFFF,
                                      //             //       ), // White stroke co
                                      //             //   ),
                                      //             //   textAlign: TextAlign.left,
                                      //             // ),
                                      //             // // Text for the FILL - drawn second (on top of the stroke)
                                      //             // Text(
                                      //             //   'NOT YOUR \nGRANDMA’S BOARD \nGAME',
                                      //             //   style: TextStyle(
                                      //             //     fontSize: isMobile
                                      //             //         ? 27
                                      //             //         : 29,
                                      //             //     fontWeight:
                                      //             //         FontWeight.w500,
                                      //             //     color: const Color(
                                      //             //       0xFFFFFFFF,
                                      //             //     ), // <--- Your original text fill color
                                      //             //     fontFamily:
                                      //             //         'ReenieBeanie-Regular',
                                      //             //     fontStyle:
                                      //             //         FontStyle.normal,
                                      //             //     height: 1,
                                      //             //   ),
                                      //             //   textAlign: TextAlign.left,
                                      //             // ),
                                      //           ],
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile ? 211 : 115,
                                          ),
                                          child: Transform(
                                            transform: Matrix4.identity()
                                              ..translate(
                                                isMobile ? 60.0 : 240.0,
                                                0.0,
                                              )
                                              ..rotateZ(isMobile ? 0.27 : 0.40),
                                            child: SizedBox(
                                              width: isMobile ? 300 : 500.59,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // Stroke and Fill Text
                                                  Stack(
                                                    children: [
                                                      // Text(
                                                      //   'scandal starts here',
                                                      //   style: TextStyle(
                                                      //     fontSize: isMobile
                                                      //         ? 33
                                                      //         : 40,
                                                      //     fontFamily:
                                                      //         'ReenieBeanie-Regular',
                                                      //     fontWeight:
                                                      //         FontWeight.w500,
                                                      //     foreground: Paint()
                                                      //       ..style = ui
                                                      //           .PaintingStyle
                                                      //           .stroke
                                                      //       ..strokeWidth =
                                                      //           isMobile
                                                      //           ? 1.4
                                                      //           : 1
                                                      //       ..color =
                                                      //           const Color(
                                                      //             0xFFD54337,
                                                      //           ),
                                                      //   ),
                                                      // ),
                                                      // Text(
                                                      //   'scandal starts here',
                                                      //   style: TextStyle(
                                                      //     fontSize: isMobile
                                                      //         ? 33
                                                      //         : 40,
                                                      //     fontFamily:
                                                      //         'ReenieBeanie-Regular',
                                                      //     fontWeight:
                                                      //         FontWeight.w500,
                                                      //     color: const Color(
                                                      //       0xFFD54337,
                                                      //     ),
                                                      //   ),
                                                      // ),
                                                    ],
                                                  ),

                                                  // SizedBox(
                                                  //   height: isMobile ? 4 : 7,
                                                  // ),
                                                  // // Vector lines aligned below the text
                                                  // Row(
                                                  //   children: [
                                                  //     Transform(
                                                  //       transform:
                                                  //           Matrix4.identity()
                                                  //             ..translate(
                                                  //               isMobile
                                                  //                   ? 180
                                                  //                   : 230.0,
                                                  //               isMobile
                                                  //                   ? -13
                                                  //                   : -19,
                                                  //             )
                                                  //             ..rotateZ(
                                                  //               isMobile
                                                  //                   ? -0.27
                                                  //                   : -0.22,
                                                  //             ),
                                                  //       child: Image.asset(
                                                  //         'assets/mainDart_File/Vector 1.png',
                                                  //         width: isMobile
                                                  //             ? 44.39
                                                  //             : 50.39,
                                                  //         height: 17.39,
                                                  //         fit: BoxFit.fill,
                                                  //       ),
                                                  //     ),
                                                  //     SizedBox(
                                                  //       width: isMobile ? 2 : 4,
                                                  //     ),
                                                  //     Transform(
                                                  //       transform:
                                                  //           Matrix4.identity()
                                                  //             ..translate(
                                                  //               isMobile
                                                  //                   ? 133
                                                  //                   : 175.0,
                                                  //               isMobile
                                                  //                   ? -10.5
                                                  //                   : -16.7,
                                                  //             )
                                                  //             ..rotateZ(
                                                  //               isMobile
                                                  //                   ? -0.295
                                                  //                   : -0.25,
                                                  //             ),
                                                  //       // transform: Matrix4.identity()..translate(isMobile ? 133:178.0, -16.5)..rotateZ(isMobile ? -0.295:-0.25),
                                                  //       child: Image.asset(
                                                  //         'assets/mainDart_File/Vector 2.png',
                                                  //         width: isMobile
                                                  //             ? 43.39
                                                  //             : 49.39,
                                                  //         height: 17.39,
                                                  //         fit: BoxFit.fill,
                                                  //       ),
                                                  //     ),
                                                  //     SizedBox(
                                                  //       width: isMobile ? 2 : 4,
                                                  //     ),
                                                  //     Transform(
                                                  //       transform:
                                                  //           Matrix4.identity()
                                                  //             ..translate(
                                                  //               isMobile
                                                  //                   ? 91
                                                  //                   : 125.0,
                                                  //               isMobile
                                                  //                   ? -7.2
                                                  //                   : -11.7,
                                                  //             )
                                                  //             ..rotateZ(
                                                  //               isMobile
                                                  //                   ? -0.275
                                                  //                   : -0.25,
                                                  //             ),
                                                  //       child: Image.asset(
                                                  //         'assets/mainDart_File/Vector 3.png',
                                                  //         width: isMobile
                                                  //             ? 38.39
                                                  //             : 42.39,
                                                  //         height: 17.39,
                                                  //         fit: BoxFit.fill,
                                                  //       ),
                                                  //     ),
                                                  //   ],
                                                  // ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Stack(
                                      //   children: [
                                      // Right-side blur image
                                      // Align(
                                      //   alignment: Alignment.topRight,
                                      //   child: Transform.translate(
                                      //     offset: Offset(-70, -30),
                                      //     child: Transform.rotate(
                                      //       angle: 0,
                                      //       child: Container(
                                      //         width: 285,
                                      //         height: 285,
                                      //         decoration: BoxDecoration(
                                      //           image: DecorationImage(
                                      //             image: AssetImage(
                                      //               'assets/mainDart_File/blurBG.png',
                                      //             ),
                                      //             fit: BoxFit.cover,
                                      //           ),
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),

                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile ? 260 : 135,
                                          ),
                                          child: SwingingLogo(),
                                        ),
                                      ),

                                      // Align(
                                      //   alignment: Alignment.topRight,
                                      //   child: Column(
                                      //     crossAxisAlignment:
                                      //         CrossAxisAlignment.end,
                                      //     children: [
                                      //       // Safety Pin Image
                                      //       Transform.translate(
                                      //         offset: Offset(-110, -15),
                                      //         child: Transform.rotate(
                                      //           angle: 0.0,
                                      //           child: Image.asset(
                                      //             'assets/mainDart_File/sfety_Pin.png',
                                      //             width: 110,
                                      //             height: 110,
                                      //           ),
                                      //         ),
                                      //       ),

                                      //       // Rotated Text
                                      //       Transform.translate(
                                      //         offset: Offset(-50, -95),
                                      //         child: Transform.rotate(
                                      //           angle: 0.2,
                                      //           child: SizedBox(
                                      //             width: 300,
                                      //             height: 200,
                                      //             child: Stack(
                                      //               alignment: Alignment.center,
                                      //               children: [
                                      //                 // Stroke (outlined text)
                                      //                 Text(
                                      //                   'Ages 6+ \n For all family, friends \n and frenemies! \n Up to 6 players!',
                                      //                   textAlign:
                                      //                       TextAlign.center,
                                      //                   style: TextStyle(
                                      //                     fontSize: 18,
                                      //                     fontFamily:
                                      //                         'AnnieUseYourTelescope-Regular',
                                      //                     fontWeight:
                                      //                         FontWeight.w500,
                                      //                     height: 1.7,
                                      //                     foreground: Paint()
                                      //                       ..style =
                                      //                           PaintingStyle
                                      //                               .stroke
                                      //                       ..strokeWidth = 0.5
                                      //                       ..color =
                                      //                           Colors.black,
                                      //                   ),
                                      //                 ),
                                      //                 // Fill (regular text)
                                      //                 Text(
                                      //                   'Ages 6+ \n For all family, friends \n and frenemies! \n Up to 6 players!',
                                      //                   textAlign:
                                      //                       TextAlign.center,
                                      //                   style: TextStyle(
                                      //                     fontSize: 18,
                                      //                     fontFamily:
                                      //                         'AnnieUseYourTelescope-Regular',
                                      //                     fontWeight:
                                      //                         FontWeight.w500,
                                      //                     height: 1.7,
                                      //                     color: Colors
                                      //                         .black, // fill color inside stroke
                                      //                   ),
                                      //                 ),
                                      //               ],
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      //],
                                      // ),

                                      Positioned(
                                        left: isMobile
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  45 -
                                                  52 // move left of center
                                            : isNarrow
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  45 -
                                                  45
                                            : 18,
                                        top: isNarrow && isMobile
                                            ? 540
                                            : isNarrow
                                            ? 633
                                            : isMobile
                                            ? 540
                                            : 595,
                                        child: Container(
                                          width: isNarrow && isMobile
                                              ? 70
                                              : isNarrow
                                              ? 70
                                              : isMobile
                                              ? 70
                                              : 110,
                                          height: isNarrow && isMobile
                                              ? 70
                                              : isNarrow
                                              ? 70
                                              : isMobile
                                              ? 70
                                              : 110,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/mainDart_File/purpleAvatars.png',
                                              ),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),

                                      Positioned(
                                        left: isMobile
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  57.5 +
                                                  (-5) // 115/2 = 57.5
                                            : isNarrow
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  57.5 +
                                                  (5)
                                            : 65,
                                        top: isMobile
                                            ? 517
                                            : isNarrow
                                            ? 609
                                            : 565,
                                        child: Container(
                                          width: isNarrow && isMobile
                                              ? 95
                                              : isNarrow
                                              ? 95
                                              : isMobile
                                              ? 95
                                              : 140,
                                          height: isNarrow && isMobile
                                              ? 95
                                              : isNarrow
                                              ? 95
                                              : isMobile
                                              ? 95
                                              : 140,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/mainDart_File/yellowAvatars.png',
                                              ),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),

                                      Positioned(
                                        left: isMobile
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  41.5 +
                                                  50
                                            : // 83/2 = 41.5
                                              isNarrow
                                            ? MediaQuery.of(
                                                        context,
                                                      ).size.width /
                                                      2 -
                                                  41.5 +
                                                  57
                                            : 160,
                                        top: isMobile
                                            ? 548
                                            : isNarrow
                                            ? 637
                                            : 605,
                                        child: Container(
                                          width: isNarrow && isMobile
                                              ? 63
                                              : isNarrow
                                              ? 68
                                              : isMobile
                                              ? 63
                                              : 100,
                                          height: isNarrow && isMobile
                                              ? 63
                                              : isNarrow
                                              ? 68
                                              : isMobile
                                              ? 63
                                              : 100,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: AssetImage(
                                                'assets/mainDart_File/greenAvatars.png',
                                              ),
                                              fit: BoxFit.fill,
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Positioned(
                                      //   left: isMobile ? 66 : 45,
                                      //   top: isMobile ? 60 : 5,
                                      //   child: SizedBox(
                                      //     width: isMobile ? 350.81 : 350.81,
                                      //     height: isMobile ? 130.63 : 100.63,
                                      //     child: Text(
                                      //       'Knowsy',
                                      //       style: TextStyle(
                                      //         color: Colors.black,
                                      //         fontSize: isMobile ? 77 : 82,
                                      //         fontFamily: 'Slackey-Regular',
                                      //         fontWeight: FontWeight.w400,
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      Visibility(
                                        visible:
                                            false, // Only show on non-mobile
                                        child: Positioned(
                                          left: isMobile ? 150 : 30,
                                          top: isMobile ? 142 : 7,
                                          child: RawMaterialButton(
                                            onPressed: () async {
                                              final Uri url = Uri.parse(
                                                'https://www.luverly.shop/',
                                              );
                                              if (await canLaunchUrl(url)) {
                                                await launchUrl(
                                                  url,
                                                  mode: LaunchMode
                                                      .externalApplication,
                                                );
                                              } else {
                                                print('Could not launch $url');
                                              }
                                            },
                                            elevation: 0,
                                            constraints:
                                                const BoxConstraints.tightFor(
                                                  width: 103.26,
                                                  height: 22,
                                                ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Container(
                                              width: isMobile ? 65 : 99.26,
                                              height: isMobile ? 18 : 20,
                                              decoration: BoxDecoration(
                                                image: DecorationImage(
                                                  image: AssetImage(
                                                    'assets/mainDart_File/luverlyLogo.png',
                                                  ),
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Positioned(
                                      //   right: isMobile ? 24 : 45,
                                      //   top: isMobile ? 18 : 32,
                                      //   child: SizedBox(
                                      //     width: isMobile ? 200 : 686,
                                      //     height: isMobile ? 120 : 528.44,
                                      //     child: Text.rich(
                                      //       TextSpan(
                                      //         children: [
                                      //           TextSpan(
                                      //             text: 'NSFW\n',
                                      //             style: TextStyle(
                                      //               color: Colors.white,
                                      //               fontSize: isMobile
                                      //                   ? 16
                                      //                   : 46,
                                      //               fontFamily:
                                      //                   'SpecialElite-Regular',
                                      //               fontWeight: FontWeight.w400,
                                      //             ),
                                      //           ),
                                      //           TextSpan(
                                      //             text: '21+ only. Obviously.',
                                      //             style: TextStyle(
                                      //               color: Colors.white,
                                      //               fontSize: isMobile
                                      //                   ? 14
                                      //                   : 16,
                                      //               fontFamily:
                                      //                   'SpecialElite-Regular',
                                      //               fontWeight: FontWeight.w400,
                                      //             ),
                                      //           ),
                                      //         ],
                                      //       ),
                                      //       textAlign: TextAlign.right,
                                      //     ),
                                      //   ),
                                      // ),
                                      
                                      Align(
                                        alignment: Alignment.bottomCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            bottom: (isNarrow && isMobile)
                                                ? 53
                                                : isNarrow
                                                ? 63
                                                : 0,
                                          ),
                                          child: SizedBox(
                                            width: isMobile ? 270 : 500.93,
                                            height: isMobile ? 55 : 45.59,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                // Stroke (outlined)
                                                Text(
                                                  'For when small talk just won’t cut it.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 17
                                                        : isNarrow
                                                        ? 17
                                                        : 18,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w500,
                                                    height: 1,
                                                    foreground: Paint()
                                                      ..style =
                                                          PaintingStyle.stroke
                                                      ..strokeWidth = 0.8
                                                      ..color = Colors.black,
                                                  ),
                                                ),
                                                // Fill
                                                Text(
                                                  'For when small talk just won’t cut it.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 17
                                                        : isNarrow
                                                        ? 17
                                                        : 18,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w500,
                                                    height: 1,
                                                    color: Colors
                                                        .black, // Text fill color
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile
                                                ? 320
                                                : isNarrow
                                                ? 380
                                                : 407,
                                          ),
                                          child: RawMaterialButton(
                                            onPressed: () {
                                              context.go('/cards/launch');
                                            },

                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    isMobile
                                                        ? 18
                                                        : isNarrow
                                                        ? 18
                                                        : 34,
                                                  ),
                                            ),

                                            fillColor: const Color(0xFFFCC902),
                                            elevation: 4,
                                            constraints:
                                                BoxConstraints.tightFor(
                                                  width: isMobile
                                                      ? 230
                                                      : isNarrow
                                                      ? 230
                                                      : 274,
                                                  height: isMobile
                                                      ? 43
                                                      : isNarrow
                                                      ? 43
                                                      : 62,
                                                ),

                                            child: Container(
                                              width: isMobile
                                                  ? 245
                                                  : isNarrow
                                                  ? 245
                                                  : 274,
                                              height: isMobile
                                                  ? 43
                                                  : isNarrow
                                                  ? 43
                                                  : 62,
                                              alignment: Alignment.center,
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  // Stroke Text
                                                  Text(
                                                    'Start Playing',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: isMobile
                                                          ? 21
                                                          : isNarrow
                                                          ? 23
                                                          : 28,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'Slackey-Regular',
                                                      height:
                                                          1.0, // Fix vertical spacing issue
                                                      foreground: Paint()
                                                        ..style = ui
                                                            .PaintingStyle
                                                            .stroke
                                                        ..strokeWidth = isMobile
                                                            ? 0.5
                                                            : isNarrow
                                                            ? 0.7
                                                            : 1
                                                        ..color = Colors.black,
                                                    ),
                                                  ),

                                                  // Fill Text
                                                  Text(
                                                    'Start Playing',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: isMobile
                                                          ? 21
                                                          : isNarrow
                                                          ? 23
                                                          : 28,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'Slackey-Regular',
                                                      color: Colors.black,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      Align(
                                        alignment: Alignment.center,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: (isNarrow && isMobile)
                                                ? 223
                                                : isNarrow
                                                ? 279
                                                : 345,
                                          ),
                                          child: SizedBox(
                                            width: isMobile ? 270 : 500.93,
                                            height: isMobile ? 55 : 45.59,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                // Stroke (outlined)
                                                Text(
                                                  'Don\'t have the game yet?',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 16
                                                        : isNarrow
                                                        ? 17
                                                        : 18,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w500,
                                                    height: 1,
                                                    foreground: Paint()
                                                      ..style =
                                                          PaintingStyle.stroke
                                                      ..strokeWidth = 0.8
                                                      ..color = Colors.black,
                                                  ),
                                                ),
                                                // Fill
                                                Text(
                                                  'Don\'t have the game yet?',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 16
                                                        : isNarrow
                                                        ? 17
                                                        : 18,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w500,
                                                    height: 1,
                                                    color: Colors
                                                        .black, // Text fill color
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile
                                                ? 426
                                                : isNarrow
                                                ? 500
                                                : 545,
                                          ),
                                          child: RawMaterialButton(
                                            onPressed: () async {
                                              final Uri url = Uri.parse(
                                                'https://www.thegamecrafter.com/games/knowsy-2025',
                                              );

                                              if (await canLaunchUrl(url)) {
                                                await launchUrl(
                                                  url,
                                                  mode: LaunchMode
                                                      .externalApplication,
                                                );
                                              } else {
                                                print('Could not launch $url');
                                              }
                                            },
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    isMobile ? 31 : 34,
                                                  ),
                                              side: BorderSide(
                                                color: const Color(
                                                  0xFFFCC902,
                                                ), // Border color
                                                width: 3.5, // Border thickness
                                              ),
                                            ),
                                            fillColor: const ui.Color.fromARGB(
                                              255,
                                              251,
                                              251,
                                              251,
                                            ),
                                            elevation: 4,
                                            constraints:
                                                BoxConstraints.tightFor(
                                                  width: isMobile
                                                      ? 135
                                                      : isNarrow
                                                      ? 135
                                                      : 220,
                                                  height: isMobile
                                                      ? 35
                                                      : isNarrow
                                                      ? 35
                                                      : 50,
                                                ),
                                            child: Container(
                                              width: isMobile
                                                  ? 135
                                                  : isNarrow
                                                  ? 135
                                                  : 220,
                                              height: isMobile
                                                  ? 35
                                                  : isNarrow
                                                  ? 35
                                                  : 50,
                                              alignment: Alignment.center,
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  // Stroke Text
                                                  Text(
                                                    'Buy Game',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: isMobile
                                                          ? 14
                                                          : isNarrow
                                                          ? 12
                                                          : 22,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'Slackey-Regular',
                                                      height: 1.0,
                                                      foreground: Paint()
                                                        ..style = ui
                                                            .PaintingStyle
                                                            .stroke
                                                        ..strokeWidth = isMobile
                                                            ? 0.1
                                                            : isNarrow
                                                            ? 0.1
                                                            : 0.6
                                                        ..color = Colors.black,
                                                    ),
                                                  ),
                                                  // Fill Text
                                                  Text(
                                                    'Buy Game',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: isMobile
                                                          ? 14
                                                          : isNarrow
                                                          ? 16
                                                          : 22,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily:
                                                          'Slackey-Regular',
                                                      color: Colors.black,
                                                      height: 1.0,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  // height: isMobile ? 1200 : 870,
                                  height: height2,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF89B8DF).withOpacity(0.46),
                                  ),
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Padding(
                                          padding: EdgeInsets.only(
                                            top: isMobile ? 40 : 85,
                                          ), // replaces top: 112
                                          child: SizedBox(
                                            width: double.infinity,
                                            height: isMobile ? 1200 : 850,
                                            child: Stack(
                                              children: [
                                                Align(
                                                  alignment:
                                                      Alignment.topCenter,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                      top: isMobile ? 75 : 0,
                                                    ),
                                                    child: SizedBox(
                                                      width: 650,
                                                      height: isMobile
                                                          ? 360
                                                          : 260,
                                                      child: Stack(
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .topCenter,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    top: 0,
                                                                  ),
                                                              child: Container(
                                                                height: 24,
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment: Alignment
                                                                .topCenter,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    top: 5,
                                                                  ),
                                                              child: SizedBox(
                                                                width: 768,
                                                                child: Padding(
                                                                  // ✅ Added horizontal spacing here
                                                                  padding: EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        isNarrow
                                                                        ? 10
                                                                        : 0, // Mobile = smaller padding
                                                                  ),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      SizedBox(
                                                                        width:
                                                                            isMobile
                                                                            ? 300
                                                                            : 768,
                                                                        child: Stack(
                                                                          alignment:
                                                                              Alignment.center,
                                                                          children: [
                                                                            Text(
                                                                              'Guess wrong.\nLaugh hard. Bond harder.',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                fontSize: isMobile
                                                                                    ? 25
                                                                                    : 32,
                                                                                fontFamily: 'Slackey-Regular',
                                                                                fontWeight: FontWeight.w500,
                                                                                height: 1.20,
                                                                                foreground: Paint()
                                                                                  ..style = ui.PaintingStyle.stroke
                                                                                  ..strokeWidth = 1
                                                                                  ..color = Colors.black,
                                                                              ),
                                                                            ),
                                                                            Text(
                                                                              'Guess wrong.\nLaugh hard. Bond harder.',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                fontSize: isMobile
                                                                                    ? 25
                                                                                    : 32,
                                                                                fontFamily: 'Slackey-Regular',
                                                                                fontWeight: FontWeight.w500,
                                                                                height: 1.20,
                                                                                color: Colors.black,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                      const SizedBox(
                                                                        height:
                                                                            24,
                                                                      ),
                                                                      Stack(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        children: [
                                                                          SizedBox(
                                                                            width:
                                                                                isMobile
                                                                                ? 300
                                                                                : isNarrow
                                                                                ? 350
                                                                                : 600,
                                                                            child: Text(
                                                                              isMobile
                                                                                  ? 'Pick a question, guess each other’s weirdest answers, and discover who really knows who best. Every wild guess and hilarious miss brings you closer (and makes you laugh till your face \nhurts).'
                                                                                  : 'Pick a question, guess each other’s weirdest answers, and discover who really knows who best. Every wild guess and hilarious miss brings you closer (and makes you laugh till your face hurts).',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                fontSize: isMobile
                                                                                    ? 19.5
                                                                                    : 20,
                                                                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                                fontWeight: FontWeight.w400,
                                                                                height: 1.5,
                                                                                foreground: Paint()
                                                                                  ..style = ui.PaintingStyle.stroke
                                                                                  ..strokeWidth = 1
                                                                                  ..color = Colors.black,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                isMobile
                                                                                ? 300
                                                                                : isNarrow
                                                                                ? 350
                                                                                : 600,
                                                                            child: Text(
                                                                              isMobile
                                                                                  ? 'Pick a question, guess each other’s weirdest answers, and discover who really knows who best. Every wild guess and hilarious miss brings you closer (and makes you laugh till your face \nhurts).'
                                                                                  : 'Pick a question, guess each other’s weirdest answers, and discover who really knows who best. Every wild guess and hilarious miss brings you closer (and makes you laugh till your face hurts).',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: isMobile
                                                                                    ? 19.5
                                                                                    : 20,
                                                                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                                fontWeight: FontWeight.w400,
                                                                                height: 1.5,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      Alignment.topCenter,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                      top: isMobile ? 430 : 270,
                                                    ),
                                                    child: SizedBox(
                                                      width: isMobile
                                                          ? 500
                                                          : 800,
                                                      height: isMobile
                                                          ? 858
                                                          : 858,
                                                      child: Stack(
                                                        children: [
                                                          Align(
                                                            alignment: Alignment
                                                                .topCenter,
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    top: 0,
                                                                  ),
                                                              child: SizedBox(
                                                                width: isMobile
                                                                    ? 350
                                                                    : 700,
                                                                height: 350,
                                                                child: Padding(
                                                                  padding: EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        isNarrow
                                                                        ? 10
                                                                        : 0,
                                                                  ),
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      // ---------- HEADING ----------
                                                                      Stack(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        children: [
                                                                          Text(
                                                                            'The ultimate upgrade from small talk to real talk.',
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: TextStyle(
                                                                              fontSize: isMobile
                                                                                  ? 25
                                                                                  : 32,
                                                                              fontFamily: 'Slackey-Regular',
                                                                              fontWeight: FontWeight.w500,
                                                                              height: 1.40,
                                                                              foreground: Paint()
                                                                                ..style = ui.PaintingStyle.stroke
                                                                                ..strokeWidth = 1
                                                                                ..color = Colors.black,
                                                                            ),
                                                                          ),
                                                                          Text(
                                                                            'The ultimate upgrade from small talk to real talk.',
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: isMobile
                                                                                  ? 25
                                                                                  : 32,
                                                                              fontFamily: 'Slackey-Regular',
                                                                              fontWeight: FontWeight.w500,
                                                                              height: 1.40,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),

                                                                      const SizedBox(
                                                                        height:
                                                                            16,
                                                                      ),

                                                                      // ---------- DESCRIPTION ----------
                                                                      Stack(
                                                                        alignment:
                                                                            Alignment.center,
                                                                        children: [
                                                                          SizedBox(
                                                                            width:
                                                                                isMobile
                                                                                ? 300
                                                                                : isNarrow
                                                                                ? 450
                                                                                : 600,
                                                                            child: Text(
                                                                              isMobile
                                                                                  ? 'Knowsy sparks silly confessions, surprise stories, and endless giggles, turning family nights and friend hangs into unforgettable moments of real connection. Because time together should be anything but \n boring.'
                                                                                  : 'Knowsy sparks silly confessions, surprise stories, and endless giggles, turning family nights and friend hangs into unforgettable moments of real connection. Because time together should be anything but boring.',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                fontSize: isMobile
                                                                                    ? 19.5
                                                                                    : 20,
                                                                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                                fontWeight: FontWeight.w400,
                                                                                height: 1.5,
                                                                                foreground: Paint()
                                                                                  ..style = ui.PaintingStyle.stroke
                                                                                  ..strokeWidth = 1
                                                                                  ..color = Colors.black,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          SizedBox(
                                                                            width:
                                                                                isMobile
                                                                                ? 300
                                                                                : isNarrow
                                                                                ? 450
                                                                                : 600,
                                                                            child: Text(
                                                                              isMobile
                                                                                  ? 'Knowsy sparks silly confessions, surprise stories, and endless giggles, turning family nights and friend hangs into unforgettable moments of real connection. Because time together should be anything but \n boring.'
                                                                                  : 'Knowsy sparks silly confessions, surprise stories, and endless giggles, turning family nights and friend hangs into unforgettable moments of real connection. Because time together should be anything but boring.',
                                                                              textAlign: TextAlign.center,
                                                                              style: TextStyle(
                                                                                color: Colors.black,
                                                                                fontSize: isMobile
                                                                                    ? 19.5
                                                                                    : 20,
                                                                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                                fontWeight: FontWeight.w400,
                                                                                height: 1.5,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),

                                                          Align(
                                                            alignment: Alignment
                                                                .topCenter,
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsets.only(
                                                                    top:
                                                                        isMobile
                                                                        ? 390
                                                                        : 266,
                                                                  ),
                                                              child: SizedBox(
                                                                width: isMobile
                                                                    ? 300
                                                                    : 700,
                                                                height: 300,
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    Stack(
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      children: [
                                                                        Text(
                                                                          'For 2–6 of your favorite weirdos.',
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: TextStyle(
                                                                            fontSize:
                                                                                isMobile
                                                                                ? 25
                                                                                : 32,
                                                                            fontFamily:
                                                                                'Slackey-Regular',
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            height:
                                                                                1.40,
                                                                            foreground: Paint()
                                                                              ..style = ui.PaintingStyle.stroke
                                                                              ..strokeWidth = isMobile
                                                                                  ? 1
                                                                                  : 1
                                                                              ..color = Colors.black,
                                                                          ),
                                                                        ),

                                                                        Text(
                                                                          'For 2–6 of your favorite weirdos.',
                                                                          textAlign:
                                                                              TextAlign.center,
                                                                          style: TextStyle(
                                                                            color:
                                                                                Colors.black,
                                                                            fontSize:
                                                                                isMobile
                                                                                ? 25
                                                                                : 32,
                                                                            fontFamily:
                                                                                'Slackey-Regular',
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            height:
                                                                                1.40,
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),

                                                                    SizedBox(
                                                                      height:
                                                                          16,
                                                                    ),

                                                                    Stack(
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      children: [
                                                                        // Text without "paint"
                                                                        SizedBox(
                                                                          width:
                                                                              isMobile
                                                                              ? 300
                                                                              : isNarrow
                                                                              ? 450
                                                                              : 600,
                                                                          child: Text(
                                                                            'Perfect for family dinners, cozy game nights, or spontaneous hangouts. Take turns guessing each other’s answers and find out who’s the ultimate mind reader, or who’s been living under a rock.',
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: TextStyle(
                                                                              fontSize: isMobile
                                                                                  ? 19.5
                                                                                  : 20,
                                                                              fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                              fontWeight: FontWeight.w400,
                                                                              height: 1.5,
                                                                              foreground: Paint()
                                                                                ..style = ui.PaintingStyle.stroke
                                                                                ..strokeWidth = isMobile
                                                                                    ? 1
                                                                                    : 1
                                                                                ..color = Colors.black,
                                                                            ),
                                                                          ),
                                                                        ),

                                                                        // Text with "paint"
                                                                        SizedBox(
                                                                          width:
                                                                              isMobile
                                                                              ? 300
                                                                              : isNarrow
                                                                              ? 450
                                                                              : 600,
                                                                          child: Text(
                                                                            'Perfect for family dinners, cozy game nights, or spontaneous hangouts. Take turns guessing each other’s answers and find out who’s the ultimate mind reader, or who’s been living under a rock.',
                                                                            textAlign:
                                                                                TextAlign.center,
                                                                            style: TextStyle(
                                                                              color: Colors.black,
                                                                              fontSize: isMobile
                                                                                  ? 19.5
                                                                                  : 20,
                                                                              fontFamily: 'AnnieUseYourTelescope-Regular',
                                                                              fontWeight: FontWeight.w400,
                                                                              height: 1.5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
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
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                LayoutBuilder(
                                  builder: (context, constraints) {

                                    double screenWidth   = constraints.maxWidth;
                                    // Check if stacking needed
                                    bool stackVertically = screenWidth < 1000;

                                    // Adjust overall container height if stacking
                                    double containerHeight = height0;

                                    return Container(
                                      width: double.infinity,
                                      height: containerHeight,
                                      clipBehavior: Clip.antiAlias,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFFAFAFA),
                                      ),
                                      child: Center(
                                        child: SizedBox(
                                          width: 1200,
                                          height: containerHeight,
                                          child: Stack(
                                            children: [
                                              // Title with Stroke
                                              Align(
                                                alignment: Alignment.topCenter,
                                                child: Transform.translate(
                                                  offset: Offset(0, 60),
                                                  child: SizedBox(
                                                    width: 515.58,
                                                    child: Stack(
                                                      alignment:
                                                          Alignment.center,
                                                      children: [
                                                        Text(
                                                          'HOW TO PLAY',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            fontSize: isMobile
                                                                ? 25
                                                                : 32,
                                                            fontFamily:
                                                                'Slackey-Regular',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            foreground: Paint()
                                                              ..style =
                                                                  PaintingStyle
                                                                      .stroke
                                                              ..strokeWidth =
                                                                  isMobile
                                                                  ? 1
                                                                  : 1
                                                              ..color = Color(
                                                                0xFF89B8DF,
                                                              ),
                                                          ),
                                                        ),
                                                        Text(
                                                          'HOW TO PLAY',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style: TextStyle(
                                                            color: Color(
                                                              0xFF89B8DF,
                                                            ),
                                                            fontSize: isMobile
                                                                ? 25
                                                                : 32,
                                                            fontFamily:
                                                                'Slackey-Regular',
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ),

                                              // Left instructions.
                                              Align(
                                                alignment: stackVertically
                                                    ? Alignment.center
                                                    : Alignment.topLeft,
                                                child: Transform.translate(
                                                  offset: Offset(
                                                    stackVertically ? 0 : 60,
                                                    stackVertically && constraints.maxWidth < 500
                                                        ? 135
                                                        : stackVertically
                                                        ? 140.26
                                                        : constraints.maxWidth < 500
                                                        ? 70.0
                                                        : 147,
                                                  ),
                                                  child: Padding(
                                                    padding: EdgeInsets.symmetric(
                                                      horizontal: isNarrow
                                                          ? 60
                                                          : 0,
                                                    ), // Keeps equal left & right spacing
                                                    child: SizedBox(
                                                      width: constraints.maxWidth < 500
                                                          ? double.infinity
                                                          : isGreater
                                                          ? 543
                                                          : 687,
                                                      height:
                                                          stackVertically &&
                                                              constraints.maxWidth < 500
                                                          ? 860
                                                          : stackVertically
                                                          ? 690.26
                                                          : constraints.maxWidth < 500
                                                          ? 860.26
                                                          : 560.26,
                                                      child: Stack(
                                                        alignment:
                                                            Alignment.center,
                                                        children: [
                                                          // Stroke text
                                                          Text(
                                                            '1. Person with the longest hair is first Very Interesting Person (VIP). The next VIP will be the player to their left.\n\n'
                                                            '2. VIP draws topic card. & sets it in the middle of the table so everyone can see what it says. The VIP can pick a different topic if they don\'t like the topic they\'ve chosen, or if it doesn\'t apply to them.\n\n'
                                                            '3. VIP picks their preference, and puts color cards face down on their board in the designated spots.\n\n'
                                                            '4. Everyone else guesses the VIP’s choices by putting their color cards, color side face down on their individual board in the order they think the VIP chose.\n\n'
                                                            '5. VIP reveals first card on their board and everyone compares their guesses.\n\n'
                                                            '6. Repeat until all cards are revealed.\n\n'
                                                            '7. Tally score.\n\n'
                                                            '8. Next VIP picks topic card and the game continues.\n\n'
                                                            '9. First person to reach 30 points wins!',
                                                            style: TextStyle(
                                                              fontSize: constraints.maxWidth < 500
                                                                  ? 19.5
                                                                  : 20,
                                                              fontFamily:
                                                                  'AnnieUseYourTelescope-Regular',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              height: constraints.maxWidth < 500
                                                                  ? 1.2
                                                                  : 1.1,
                                                              foreground: Paint()
                                                                ..style =
                                                                    PaintingStyle
                                                                        .stroke
                                                                ..strokeWidth =
                                                                    0.8
                                                                ..color = Colors
                                                                    .black,
                                                            ),
                                                            textAlign: TextAlign
                                                                .left, 
                                                          ),
                                                          // Fill text
                                                          Text(
                                                            '1. Person with the longest hair is first Very Interesting Person (VIP). The next VIP will be the player to their left.\n\n'
                                                            '2. VIP draws topic card. & sets it in the middle of the table so everyone can see what it says. The VIP can pick a different topic if they don\'t like the topic they\'ve chosen, or if it doesn\'t apply to them.\n\n'
                                                            '3. VIP picks their preference, and puts color cards face down on their board in the designated spots.\n\n'
                                                            '4. Everyone else guesses the VIP’s choices by putting their color cards, color side face down on their individual board in the order they think the VIP chose.\n\n'
                                                            '5. VIP reveals first card on their board and everyone compares their guesses.\n\n'
                                                            '6. Repeat until all cards are revealed.\n\n'
                                                            '7. Tally score.\n\n'
                                                            '8. Next VIP picks topic card and the game continues.\n\n'
                                                            '9. First person to reach 30 points wins!',
                                                            style: TextStyle(
                                                              fontSize: constraints.maxWidth < 500
                                                                  ? 19.5
                                                                  : 20,
                                                              fontFamily:
                                                                  'AnnieUseYourTelescope-Regular',
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              height: constraints.maxWidth < 500
                                                                  ? 1.2
                                                                  : 1.1,
                                                              color:
                                                                  const ui.Color.fromARGB(
                                                                    255,
                                                                    5,
                                                                    4,
                                                                    4,
                                                                  ),
                                                            ),
                                                            textAlign: TextAlign
                                                                .left, 
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              
                                              Align(
                                                alignment:
                                                    Alignment.bottomCenter,
                                                child: Transform.translate(
                                                  offset: Offset(0, constraints.maxWidth < 500 ? 50 : 0),
                                                  child: Transform.rotate(
                                                    angle: 0.0,
                                                    child: Container(
                                                      width: constraints.maxWidth < 500
                                                          ? 240
                                                          : 400,
                                                      height: constraints.maxWidth < 500
                                                          ? 120
                                                          : 170,
                                                      decoration: BoxDecoration(
                                                        image: DecorationImage(
                                                          image: AssetImage(
                                                            'assets/mainDart_File/groupPics.png',
                                                          ),
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                         
                                              stackVertically
                                                  ? Stack(
                                                      children: [
                                                        // Right-side blur image
                                                        Align(
                                                          alignment: Alignment
                                                              .topRight,
                                                          child: Transform.translate(
                                                            offset: Offset(
                                                              constraints.maxWidth < 500
                                                                  ? -50
                                                                  : -50,
                                                              constraints.maxWidth < 500
                                                                  ? 69 : isNarrow ? 85 : 120,
                                                            ),
                                                            child: Transform.rotate(
                                                              angle: 0.0,
                                                              child: Container(
                                                                width: constraints.maxWidth < 500
                                                                    ? 280
                                                                    : 400,
                                                                height: constraints.maxWidth < 500
                                                                    ? 280
                                                                    : 400,
                                                                decoration: BoxDecoration(
                                                                  image: DecorationImage(
                                                                    image: AssetImage(
                                                                      'assets/mainDart_File/paper.png',
                                                                    ),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        // Text + Safety Pin
                                                        Align(
                                                          alignment: Alignment
                                                              .topRight,
                                                          child: Transform.translate(
                                                            offset: Offset(
                                                                constraints.maxWidth < 500
                                                                  ? -81: isNarrow ? -153
                                                                  : -270,
                                                                constraints.maxWidth < 500
                                                                  ? 170: isNarrow ? 220
                                                                  : 277,
                                                            ),
                                                            child: Stack(
                                                              clipBehavior:
                                                                  Clip.none,
                                                              children: [
                                                                SizedBox(
                                                                  width: 180.33,
                                                                  height:
                                                                      225.45,
                                                                  child: Transform.rotate(
                                                                    angle: -0.3,
                                                                    child: Text(
                                                                      'Build inside jokes \n you\'ll be quoting \n for weeks.',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                              constraints.maxWidth < 500 ? 16 : 20,
                                                                        fontFamily:
                                                                            'AnnieUseYourTelescope-Regular',
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        height:
                                                                              constraints.maxWidth < 500 ? 1.6 : 2.0,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Positioned(
                                                                  top:  constraints.maxWidth < 500
                                                                      ? -90 : isNarrow ? -119
                                                                      : -122,
                                                                  left:   constraints.maxWidth < 500
                                                                      ? 0
                                                                      : isNarrow
                                                                      ? -65
                                                                      : -106,
                                                                  child: Transform.rotate(
                                                                    angle: -0.3,
                                                                    child: Image.asset(
                                                                      'assets/mainDart_File/sfety_Pin.png',
                                                                      width:
                                                                          constraints.maxWidth < 500
                                                                          ? 110
                                                                          : 210,
                                                                      height:
                                                                          constraints.maxWidth < 500
                                                                          ? 110
                                                                          : 170,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    )
                                                  : Stack(
                                                      children: [
                                                        // Right-side blur image
                                                        Align(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          child: Transform.translate(
                                                            offset: Offset(
                                                              -90,
                                                              27,
                                                            ),
                                                            child: Transform.rotate(
                                                              angle: 0.2,
                                                              child: Container(
                                                                width: 400,
                                                                height: 400,
                                                                decoration: BoxDecoration(
                                                                  image: DecorationImage(
                                                                    image: AssetImage(
                                                                      'assets/mainDart_File/paper.png',
                                                                    ),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),

                                                        // Right-side text + safety pin
                                                        Align(
                                                          alignment: Alignment
                                                              .centerRight,
                                                          child: Transform.translate(
                                                            offset: Offset(
                                                              -189,
                                                              54,
                                                            ),
                                                            child: Stack(
                                                              clipBehavior:
                                                                  Clip.none,
                                                              children: [
                                                                SizedBox(
                                                                  width: 200.33,
                                                                  height:
                                                                      180.45,
                                                                  child: Transform.rotate(
                                                                    angle: -0.20,
                                                                    child: Text(
                                                                      'Build inside jokes \n you\'ll be quoting \n for weeks.',
                                                                      textAlign:
                                                                          TextAlign
                                                                              .center,
                                                                      style: TextStyle(
                                                                        color: Colors
                                                                            .black,
                                                                        fontSize:
                                                                            24,
                                                                        fontFamily:
                                                                            'AnnieUseYourTelescope-Regular',
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        height:
                                                                            1.6,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                                Positioned(
                                                                  top: isMobile ? -70 : -123,
                                                                  left: -20,
                                                                  child: Transform.rotate(
                                                                    angle:
                                                                        -0.15,
                                                                    child: Image.asset(
                                                                      'assets/mainDart_File/sfety_Pin.png',
                                                                      width:
                                                                          210,
                                                                      height:
                                                                          170,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),

                                Container(
                                  width: double.infinity,
                                  // height: isMobile ? 544 : 400,
                                  height: height3,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF84D2B8).withOpacity(0.46),
                                  ),
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      bool isNarrow =
                                          constraints.maxWidth < 1000;

                                      return Stack(
                                        children: [
                                          Align(
                                            alignment: Alignment.topCenter,
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                top: isMobile ? 65 : 80,
                                              ),
                                              child: ConstrainedBox(
                                                constraints:
                                                    const BoxConstraints(
                                                      maxWidth: 1280,
                                                    ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    ConstrainedBox(
                                                      constraints:
                                                          BoxConstraints(
                                                            maxWidth: isMobile
                                                                ? 285
                                                                : 868,
                                                          ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          // Stroke + Fill Text using Stack
                                                          Stack(
                                                            alignment: Alignment
                                                                .center,
                                                            children: [
                                                              // Stroke layer
                                                              Text(
                                                                'Get on the Knowsy List!',
                                                                style: TextStyle(
                                                                  fontSize:
                                                                      isMobile
                                                                      ? 25
                                                                      : 32,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontFamily:
                                                                      'Slackey-Regular',
                                                                  fontStyle:
                                                                      FontStyle
                                                                          .normal,
                                                                  height: 1,
                                                                  foreground: Paint()
                                                                    ..style = ui
                                                                        .PaintingStyle
                                                                        .stroke
                                                                    ..strokeWidth =
                                                                        isMobile
                                                                        ? 1
                                                                        : 1
                                                                    ..color =
                                                                        const Color(
                                                                          0x00000000,
                                                                        ),
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                              // Fill layer
                                                              Text(
                                                                'Get on the Knowsy List!',
                                                                style: TextStyle(
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      isMobile
                                                                      ? 25
                                                                      : 32,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontFamily:
                                                                      'Slackey-Regular',
                                                                  fontStyle:
                                                                      FontStyle
                                                                          .normal,
                                                                  height: 1,
                                                                ),
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                              ),
                                                            ],
                                                          ),

                                                          const SizedBox(
                                                            height: 24,
                                                          ),

                                                          Padding(
                                                            padding:
                                                                EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      isMobile
                                                                      ? 0
                                                                      : 38,
                                                                ), // Adjust as needed
                                                            child: Stack(
                                                              alignment:
                                                                  Alignment
                                                                      .center,
                                                              children: [
                                                                // Stroke Text (behind)
                                                                Text(
                                                                  isMobile
                                                                      ? 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.'
                                                                      : 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextStyle(
                                                                    fontSize:
                                                                        isMobile
                                                                        ? 19.5
                                                                        : 20,
                                                                    fontFamily:
                                                                        'AnnieUseYourTelescope-Regular',
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    height: 1.5,
                                                                    foreground: Paint()
                                                                      ..style =
                                                                          PaintingStyle
                                                                              .stroke
                                                                      ..strokeWidth =
                                                                          0.8
                                                                      ..color =
                                                                          Colors
                                                                              .black,
                                                                  ),
                                                                ),
                                                                // Fill Text (on top)
                                                                Text(
                                                                  isMobile
                                                                      ? 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.'
                                                                      : 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.',
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  style: TextStyle(
                                                                    color: Colors
                                                                        .black,
                                                                    fontSize:
                                                                        isMobile
                                                                        ? 19.5
                                                                        : 20,
                                                                    fontFamily:
                                                                        'AnnieUseYourTelescope-Regular',
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    height: 1.5,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),

                                                          const SizedBox(
                                                            height: 50,
                                                          ),

                                                          // Email input and button
                                                          isNarrow
                                                              ? Column(
                                                                  children: [
                                                                    _emailField(),
                                                                    const SizedBox(
                                                                      height:
                                                                          20,
                                                                    ),
                                                                    _surrenderButton(
                                                                      context,
                                                                    ),
                                                                  ],
                                                                )
                                                              : Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .center,
                                                                  children: [
                                                                    _emailField(),
                                                                    const SizedBox(
                                                                      width: 30,
                                                                    ),
                                                                    _surrenderButton(
                                                                      context,
                                                                    ),
                                                                  ],
                                                                ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),

                                Container(
                                  width: double.infinity,
                                  // height: isMobile ? 525 : 375,
                                  height: height4,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                  ),
                                  child: Stack(
                                    children: [
                                      // Headline
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Transform.translate(
                                          offset: Offset(0, isMobile ? 54 : 55),
                                          child: SizedBox(
                                            width: isMobile ? 280 : 1196,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                // Stroke layer
                                                Text(
                                                  'When you’re done playing nice…',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 25
                                                        : 32,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily:
                                                        'Slackey-Regular',
                                                    height: 1.5,
                                                    foreground: Paint()
                                                      ..style = ui
                                                          .PaintingStyle
                                                          .stroke
                                                      ..strokeWidth = isMobile
                                                          ? 1
                                                          : 1
                                                      ..color = Colors.black,
                                                  ),
                                                ),
                                                // Fill layer
                                                Text(
                                                  'When you’re done playing nice…',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: isMobile
                                                        ? 25
                                                        : 32,
                                                    fontWeight: FontWeight.w500,
                                                    fontFamily:
                                                        'Slackey-Regular',
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Subtext
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Transform.translate(
                                          offset: Offset(
                                            0,
                                            isMobile ? 175 : 138,
                                          ),
                                          child: SizedBox(
                                            width: isMobile ? 220 : 1168,
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                // Stroke text
                                                Text(
                                                  'Meet Sleazy: the cheeky, 18+ version for your wild side.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 19.5
                                                        : 20,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w400,
                                                    height: 1.5,
                                                    foreground: Paint()
                                                      ..style =
                                                          PaintingStyle.stroke
                                                      ..strokeWidth = 0.8
                                                      ..color = Colors.black,
                                                  ),
                                                ),
                                                // Fill text
                                                Text(
                                                  'Meet Sleazy: the cheeky, 18+ version for your wild side.',
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontSize: isMobile
                                                        ? 19.5
                                                        : 20,
                                                    fontFamily:
                                                        'AnnieUseYourTelescope-Regular',
                                                    fontWeight: FontWeight.w400,
                                                    height: 1.5,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Button
                                      Align(
                                        alignment: Alignment.topCenter,
                                        child: Transform.translate(
                                          offset: Offset(
                                            0,
                                            isMobile ? 303 : 218,
                                          ),
                                          child: MouseRegion(
                                            cursor: SystemMouseCursors
                                                .click, // Shows finger pointer on hover
                                            child: RawMaterialButton(
                                              onPressed: () async {
                                                final Uri url = Uri.parse(
                                                  'https://www.sleazy.game/',
                                                );

                                                if (await canLaunchUrl(url)) {
                                                  await launchUrl(
                                                    url,
                                                    mode: LaunchMode
                                                        .externalApplication,
                                                  );
                                                } else {
                                                  print(
                                                    'Could not launch $url',
                                                  );
                                                }
                                              },
                                              constraints: BoxConstraints(
                                                minWidth: isMobile ? 300 : 338,
                                                minHeight: 53,
                                              ),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 24,
                                                    vertical: 12,
                                                  ),
                                              fillColor: Color(0xFFFCC902),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(30),
                                              ),
                                              child: Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  // Stroke text
                                                  Text(
                                                    'Click here to play dirty',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                      fontFamily:
                                                          'AnnieUseYourTelescope-Regular',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      height: 1.5,
                                                      foreground: Paint()
                                                        ..style =
                                                            PaintingStyle.stroke
                                                        ..strokeWidth = 0.8
                                                        ..color = Colors.black,
                                                    ),
                                                  ),
                                                  // Fill text
                                                  Text(
                                                    'Click here to play dirty',
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                      fontFamily:
                                                          'AnnieUseYourTelescope-Regular',
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      height: 1.5,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),

                                      // Image 1
                                      Align(
                                        alignment: isMobile
                                            ? Alignment.center
                                            : Alignment.bottomRight,
                                        child: Transform.translate(
                                          offset: Offset(
                                            isMobile ? -80 : -187,
                                            isMobile ? 227.5 : -0,
                                          ),
                                          child: _imageBox(
                                            "assets/mainDart_File/blue avatars 2.png",
                                            isMobile ? 80 : 80,
                                            isMobile ? 80 : 80,
                                          ),
                                        ),
                                      ),

                                      // Image 2
                                      Align(
                                        alignment: isMobile
                                            ? Alignment.center
                                            : Alignment.bottomRight,
                                        child: Transform.translate(
                                          offset: Offset(
                                            isMobile ? -30 : -126,
                                            isMobile ? 225 : 0,
                                          ),
                                          child: _imageBox(
                                            "assets/mainDart_File/yellow avatars 3.png",
                                            isMobile ? 80 : 85,
                                            isMobile ? 80 : 85,
                                          ),
                                        ),
                                      ),

                                      // Image 3
                                      Align(
                                        alignment: isMobile
                                            ? Alignment.center
                                            : Alignment.bottomRight,
                                        child: Transform.translate(
                                          offset: Offset(
                                            isMobile ? 20 : -65,
                                            isMobile ? 228.1 : 0,
                                          ),
                                          child: _imageBox(
                                            "assets/mainDart_File/green avatars 2.png",
                                            isMobile ? 80 : 85,
                                            isMobile ? 80 : 85,
                                          ),
                                        ),
                                      ),

                                      // Image 4
                                      Align(
                                        alignment: isMobile
                                            ? Alignment.center
                                            : Alignment.bottomRight,
                                        child: Transform.translate(
                                          offset: Offset(
                                            isMobile ? 65 : -10,
                                            isMobile ? 224 : -0,
                                          ),
                                          child: _imageBox(
                                            "assets/mainDart_File/red avatars 2.png",
                                            isMobile ? 100 : 90,
                                            isMobile ? 95 : 90,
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
                      ],
                    ),
                  ),
                  // Footer at end
                  const FooterSection(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// widgets.
Widget _imageBox(String path, double width, double height) {
  return Image.asset(path, width: width, height: height, fit: BoxFit.contain);
}

Widget _socialIconButton(String assetPath, String url) {
  return RawMaterialButton(
    onPressed: () async {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        print('Could not launch $uri');
      }
    },
    constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
    padding: EdgeInsets.zero,
    shape: const CircleBorder(),
    child: Image.asset(assetPath, width: 24, height: 24, fit: BoxFit.contain),
  );
}

Widget _emailField() {
  return Container(
    width: 460,
    height: 45,
    decoration: ShapeDecoration(
      shape: RoundedRectangleBorder(
        side: const BorderSide(width: 1, color: Colors.black),
        borderRadius: BorderRadius.circular(30),
      ),
    ),
    padding: const EdgeInsets.symmetric(horizontal: 22),
    alignment: Alignment.center,
    child: TextField(
      key: const ValueKey('email_input_field'),
      controller: _emailController,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontFamily: 'AnnieUseYourTelescope-Regular',
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      cursorColor: Colors.black,
      decoration: InputDecoration(
        isCollapsed: true,
        hintText: 'Drop your email (let the games begin!)',
        hintStyle: TextStyle(
          color: Colors.black,
          fontSize: 17,
          fontFamily: 'AnnieUseYourTelescope-Regular',
          fontWeight: FontWeight.w400,
          height: 1.5,
        ),
        border: InputBorder.none,
      ),
    ),
  );
}

Widget _footerLinkButton(String text, VoidCallback onTap) {
  return MouseRegion(
    cursor: SystemMouseCursors.click,
    child: RawMaterialButton(
      onPressed: onTap,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      child: Text(
        text,
        style: const TextStyle(
          decoration: TextDecoration.underline,
          color: Colors.black,
          fontSize: 13,
          fontFamily: 'Roboto-Regular',
          fontWeight: FontWeight.w400,
          height: 1.5,
        ),
      ),
    ),
  );
}

// Widget _surrenderButton(BuildContext context) {
//   return MouseRegion(
//     cursor: SystemMouseCursors.click, // Show finger pointer on hover
//     child: RawMaterialButton(
//       onPressed: () {
//         showDialog(
//           context: context,
//           builder: (BuildContext context) {
//             return AlertDialog(
//               // title: const Text(' Submitted'),
//               content: const Text('Thanks! We’ve got your email.'),
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).pop(); // Close the dialog
//                   },
//                   child: const Text('Okay'),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//       constraints: const BoxConstraints(minWidth: 200, minHeight: 48),
//       fillColor: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       child: const Text(
//         'Surrender',
//         style: TextStyle(
//           color: Color(0xFFD54337),
//           fontSize: 16,
//           fontFamily: 'SpecialElite-Regular',
//           fontWeight: FontWeight.w400,
//           height: 1.5,
//         ),
//       ),
//     ),
//   );
// }
// Future<bool> _submitEmail(BuildContext context) async {
//   final email = _emailController.text.trim();
// final bool isValid = RegExp(
//   r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"
// ).hasMatch(email);

// if (!isValid) {
//   showDialog(
//     context: context,
//     builder: (context) => AlertDialog(
//       backgroundColor: const Color(0xFFDA5440),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       content: const Text(
//         'Please enter a valid email.',
//         style: TextStyle(
//           color: Colors.white,
//           fontFamily: 'ReenieBeanie-Regular',
//           fontSize: 24,
//         ),
//       ),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.of(context).pop(),
//           child:  Text(
//             'OK',
//             style: TextStyle(
//               color: Colors.white,
//               fontFamily: 'ReenieBeanie-Regular',
//               fontSize: 27,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
//   return false;
// }

//   try {
//     await _dbRef.push().set({'email': email});
//     _emailController.clear();
//     return true;
//   } catch (e) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Error saving email: $e')),
//     );
//     return false;
//   }
// }

Future<bool> _submitEmail(BuildContext context) async {
  final email = _emailController.text.trim();

  print("Raw input: ${_emailController.text}");
  print("Trimmed email: $email");
  print("Email is invalid or too long. Length: ${email.length}");

  final bool isValid = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  ).hasMatch(email);

  print("Email validation result: $isValid");

  if (!isValid || email.length > 50) {
    print("Email is invalid or too long. Length: ${email.length}");
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF84D2B8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: const Text(
          'Please enter a valid email.',
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'AnnieUseYourTelescope-Regular',
            fontSize: 24,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'OK',
              style: TextStyle(
                color: Colors.white,
                fontFamily: 'AnnieUseYourTelescope-Regular',
                fontSize: 27,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    return false;
  }

  // Continue if valid
  try {
    await _dbRef.push().set({'email': email});
    _emailController.clear();
    print("Email successfully saved to database.");
    return true;
  } catch (e) {
    print("Error while saving email: $e");
    return false;
  }
}

// Add this to your class.
final TextEditingController _emailController = TextEditingController();
final DatabaseReference _dbRef = FirebaseDatabase.instance.ref("emails");

Widget _surrenderButton(BuildContext context) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 1000;

      return Center(
        child: Padding(
          padding: EdgeInsets.only(
            top: isNarrow ? 24 : 0,
          ), // Top spacing if narrow
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: RawMaterialButton(
              key: const ValueKey('submit_email_button'),
              onPressed: () async {
                final success = await _submitEmail(context);

                if (success) {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: const Color(0xFF89B8DF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      content: const Text(
                        'Thanks! We’ve got your email.',
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'AnnieUseYourTelescope-Regular',
                          fontSize: 24,
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text(
                            'Okay',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'AnnieUseYourTelescope-Regular',
                              fontSize: 27,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },

              constraints: const BoxConstraints(minWidth: 200, minHeight: 48),
              fillColor: const Color(0xFFFCC902),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: const Text(
                'Submit',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  fontFamily: 'AnnieUseYourTelescope-Regular',
                  fontWeight: FontWeight.w600,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}