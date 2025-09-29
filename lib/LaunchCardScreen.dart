import 'dart:async'; // Import the async library for the Timer
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui' as ui;
import 'dart:html' as html;
import 'package:go_router/go_router.dart';
// import 'package:webview_flutter/webview_flutter.dart';
import 'package:Knowsy/buy_game_webview.dart';
import 'package:Knowsy/footer_section.dart';

// ========================================================================= //
// ## Step 1: MAKE SURE THIS IMPORT IS CORRECT ##
// This import is necessary for the navigation to work.
// I've created a placeholder class for it at the bottom so the code runs.
// ========================================================================= //

import 'package:Knowsy/topic_deck.dart';
import 'package:Knowsy/main.dart';


// Imports for Firebase

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

class KnowsyLogo extends StatelessWidget {
  const KnowsyLogo({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    final double imageWidth  = isMobile ? 150 : 930.41;
    final double imageHeight = isMobile ? 120 : 280.41;
    return Container(
      width: imageWidth,
      height: imageHeight,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/introPage/knowsyText.png'),
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class LaunchCardScreen extends StatefulWidget {
  const LaunchCardScreen({super.key});
  @override
  State<LaunchCardScreen> createState() => _LaunchCardScreenState();
}

class _LaunchCardScreenState extends State<LaunchCardScreen> {

  late final StreamSubscription<html.PopStateEvent> _popStateListener;

  // State for text visibility.
  // State for text visibility.

  bool _isDescriptionVisible = false;
  bool _isPromoHeaderVisible = false;
  bool _isFooterHeaderVisible = false;

  // State for image position animation
  double _knowsyTextTop  = 308.0; // Initial center position
  double _familyImageTop = 414.0; // Initial center position

// void enableBrowserBack() {
//   html.window.history.pushState(null, '', html.window.location.href);
// }

  @override
  void dispose() {
  
    _popStateListener.cancel();
    super.dispose();

  }

@override
void initState() {
  super.initState();
  
      WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAllAnimations(context);
    });

 }

  // ## REFINED: A single, clear function to manage all animations ##
  void _startAllAnimations(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    final bool isNarrow = MediaQuery.of(context).size.width < 1000;
    // ## CHANGED: Start the image movement after 1.5 seconds. ##
    // The images will stay in the center until this timer fires.
    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          // Trigger the 1-second move animation.
           _knowsyTextTop = 96.0;
          _familyImageTop = isMobile
              ? 545
              : isNarrow
              ? 545.0
              : 545.0;
        });
      }
    });

    // ## ADJUSTED: Start fading in text after the image movement begins. ##
    Timer(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          _isDescriptionVisible = true;
        });
      }
    });

    // ## ADJUSTED: Start fading in the promo header. ##
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) {
        setState(() {
          _isPromoHeaderVisible = true;
        });
      }
    });

    // ## ADJUSTED: Start fading in the footer. ##
    Timer(const Duration(milliseconds: 2800), () {
      if (mounted) {
        setState(() {
          _isFooterHeaderVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    final bool isNarrow = MediaQuery.of(context).size.width < 1000;
    final bool isMobile = MediaQuery.of(context).size.width < 537;
    final screenWidth   = MediaQuery.of(context).size.width;

    final double imageWidth         = isMobile ? 272 : 620.41;
    final double imageHeight        = isMobile ? 84 : 150.41;
    final bool   isNarrowAndMobile  = screenWidth < 1000;

    return Scaffold(
      backgroundColor: Colors.white, // Ensures the entire background is white
      body: SingleChildScrollView(
        // This widget makes the content scrollable
        child: Column(
          children: [
            // ## 1. FIRST CONTAINER (HERO SECTION) ##
            Container(
              width: isMobile
                  ? 360
                  : isNarrow
                  ? screenWidth
                  : screenWidth,
              height: isMobile
                  ? 735
                  : isNarrow
                  ? 735
                  : 735,
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(color: Colors.white),
              child: Stack(
                children: [
                  Positioned(
                    left: 0,
                    top: 0,
                    child: Container(
                      width: 360,
                      height: 800,
                      decoration: const BoxDecoration(color: Colors.white),
                    ),
                  ),

                  // # REPLACE THIS WIDGET ##
                  AnimatedPositioned(
                    // Set the animation duration to 2 seconds
                    duration: const Duration(milliseconds: 1000),
                    // Use a curve for a nice ease-in-out effect
                    curve: Curves.easeInOut,
                    // The 'top' is now controlled by our state variable
                    top: _knowsyTextTop,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: imageWidth,
                      height: imageHeight,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/introPage/knowsyTextFull.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 15,
                    top: 20,
                    child: Container(
                      width: 58,
                      height: 56,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/introPage/knowsylogo.png"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  // ## TEXT WIDGET USING ALIGN ##
                  Align(
                    // 1. Align the widget to the top-center of the Stack
                    alignment: Alignment.topCenter,
                    child: Padding(
                      // 2. Push it down by the desired amount
                      padding: EdgeInsets.only(
                        top: isMobile
                            ? 210.0
                            : isNarrow
                            ? 260.0
                            : 260.0,
                      ),
                      child: AnimatedOpacity(
                        opacity: _isDescriptionVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 1900),
                        child: SizedBox(
                          width: isMobile
                              ? 317
                              : isNarrow
                              ? 398
                              : 620,
                          height: 391,
                           child: Stack(
                            children: [
                              // Stroke Text (Behind)
                              Text(
                                isMobile
                                    ? 'Already have the Knowsy game?\nThis app gives you an endless supply of fresh, fun topics to keep the laughter going. \n\nUse it alongside your physical game\nboard & when you’ve played through\nyour cards or want new topics, just\npick a topic here and play as usual!'
                                    : isNarrow
                                    ? 'Already have the Knowsy game?\n\nThis app gives you an endless supply of fresh, fun\ntopics to keep the laughter going. \n\nUse it alongside your physical game board & when\nyou’ve played through your cards or want new topics,\njust pick a topic here and play as usual!'
                                    : 'Already have the Knowsy game?\n\nThis app gives you an endless supply of fresh, fun topics to keep the laughter going. \n\nUse it alongside your physical game board & when you’ve played through\nyour cards or want new topics, just pick a topic here and play as usual!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isMobile
                                      ? 20
                                      : isNarrow
                                      ? 20
                                      : 21,
                                  fontFamily: 'AnnieUseYourTelescope-Regular',
                                  fontWeight: FontWeight.w400,
                                  height: 1.7,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 1
                                    ..color = Colors.black,
                                ),
                              ),
                              // Fill Text (Front)
                              Text(
                                isMobile
                                    ? 'Already have the Knowsy game?\nThis app gives you an endless supply of fresh, fun topics to keep the laughter going. \n\nUse it alongside your physical game\nboard & when you’ve played through\nyour cards or want new topics, just\npick a topic here and play as usual!'
                                    : isNarrow
                                    ? 'Already have the Knowsy game?\n\nThis app gives you an endless supply of fresh, fun\ntopics to keep the laughter going. \n\nUse it alongside your physical game board & when\nyou’ve played through your cards or want new topics,\njust pick a topic here and play as usual!'
                                    : 'Already have the Knowsy game?\n\nThis app gives you an endless supply of fresh, fun topics to keep the laughter going. \n\nUse it alongside your physical game board & when you’ve played through\nyour cards or want new topics, just pick a topic here and play as usual!',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: isMobile
                                      ? 20
                                      : isNarrow
                                      ? 20
                                      : 21,
                                  fontFamily: 'AnnieUseYourTelescope-Regular',
                                  fontWeight: FontWeight.w400,
                                  height: 1.7,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Full code for the "Start playing" button, synced to the description text's animation.
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: isMobile
                            ? 610
                            : isNarrow
                            ? 610
                            : 610.0,
                      ),
                      child: AnimatedOpacity(
                        opacity: _isDescriptionVisible ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 2400),
                        child: RawMaterialButton(
                          onPressed: () {
                      context.go('/cards/launch/topicdeck');
                          },
                          fillColor: const Color(0xFFFCC902),
                          elevation: 4.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          constraints: BoxConstraints.tightFor(
                            width: isMobile
                                ? 254
                                : isNarrow
                                ? 280
                                : 284,
                            height: 48,
                          ),
                          child: Center(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  'Start playing',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontFamily: 'Slackey-Regular',
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                    foreground: Paint()
                                      ..style = PaintingStyle.stroke
                                      ..strokeWidth = 0.8
                                      ..color = Colors.black,
                                  ),
                                ),
                                const Text(
                                  'Start playing',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 24,
                                    fontFamily: 'Slackey-Regular',
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Full code for the "scroll down" indicator, synced to the main text's animation.
                  Positioned(
                    left: 0,
                    right: 0,
                    top: isMobile
                        ? 650
                        : isNarrow
                        ? 650
                        : 650,
                    child: AnimatedOpacity(
                      // Controlled by the same variable as the description text and button.
                      opacity: _isDescriptionVisible ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 2500),
                      child: SizedBox(
                        width: double.infinity,
                        height: 49,
                        child: Center(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/introPage/downArrow.png',
                                  width: 12,
                                  height: 12,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'scroll down to learn more',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontFamily: 'AnnieUseYourTelescope-Regular',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Image.asset(
                                  'assets/introPage/downArrow.png',
                                  width: 12,
                                  height: 12,
                                  fit: BoxFit.contain,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 1000),
                    curve: Curves.easeInOut,
                    top: _familyImageTop,
                    left: (MediaQuery.of(context).size.width - 250) / 4,
                    right: (MediaQuery.of(context).size.width - 250) / 4,
                    child: Container(
                      width: 250,
                      height: 72,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/introPage/knowsyFamily.png",
                          ),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    left: 82.45,
                    top: 771.93,
                    child: Container(
                      transform: Matrix4.identity()
                        ..translate(0.0, 0.0)
                        ..rotateZ(-3.14),
                      width: 15.44,
                      height: 15.44,
                      child: const Stack(),
                    ),
                  ),
                  Positioned(
                    left: 82.45,
                    top: 767.44,
                    child: Container(
                      transform: Matrix4.identity()
                        ..translate(0.0, 0.0)
                        ..rotateZ(-3.14),
                      width: 15.44,
                      height: 15.44,
                      child: const Stack(),
                    ),
                  ),
                  Positioned(
                    left: 293.44,
                    top: 771.93,
                    child: Container(
                      transform: Matrix4.identity()
                        ..translate(0.0, 0.0)
                        ..rotateZ(-3.14),
                      width: 15.44,
                      height: 15.44,
                      child: const Stack(),
                    ),
                  ),
                  Positioned(
                    left: 293.44,
                    top: 767.44,
                    child: Container(
                      transform: Matrix4.identity()
                        ..translate(0.0, 0.0)
                        ..rotateZ(-3.14),
                      width: 15.44,
                      height: 15.44,
                      child: const Stack(),
                    ),
                  ),
                  // Positioned(
                  //   top: 26,
                  //   right: 26,
                  //   child: RawMaterialButton(
                  //     onPressed: () {
                  //       if (Navigator.canPop(context)) {
                  //         // Go back if there’s a previous screen
                  //         Navigator.pop(context);
                  //       } else {
                  //         //  If nothing to pop, navigate to LandingPage1Sleazy
                  //         Navigator.pushReplacement(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) => const LandingPage1Sleazy(),
                  //           ),
                  //         );
                  //       }
                  //     },
                  //     fillColor: const Color(0xFFFCC902),
                  //     elevation: 2.0,
                  //     shape: RoundedRectangleBorder(
                  //       borderRadius: BorderRadius.circular(20.0),
                  //     ),
                  //     constraints: const BoxConstraints.tightFor(
                  //       width: 74.0,
                  //       height: 42.0,
                  //     ),
                  //     child: Stack(
                  //       children: <Widget>[
                  //         // Stroke text
                  //         Text(
                  //           'Home',
                  //           style: TextStyle(
                  //             fontSize: isNarrowAndMobile ? 23 : 25,
                  //             fontFamily: 'AnnieUseYourTelescope-Regular',
                  //             fontWeight: FontWeight.bold,
                  //             foreground: Paint()
                  //               ..style = PaintingStyle.stroke
                  //               ..strokeWidth = 0.1
                  //               ..color = Colors.black,
                  //           ),
                  //         ),

                  //         // Fill text
                  //         Text(
                  //           'Home',
                  //           style: TextStyle(
                  //             color: Colors.black,
                  //             fontSize: isNarrowAndMobile ? 23 : 25,
                  //             fontFamily: 'AnnieUseYourTelescope-Regular',
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ],
                  //     ),
                  //   ),
                  // ),

                  // MODIFICATION END
                ],
              ),
            ),

            // ## 2. SECOND CONTAINER (SLEAZY PROMO) ##
            Container(
              width: double.infinity,
              height: isMobile ? 525 : 460,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFF89B8DF).withOpacity(0.41),
              ),
              child: Stack(
                children: [
                  // ======================================================= //
                  // ## TEXT 2: NOW CONTROLLED BY VISIBILITY WIDGET ##
                  // ======================================================= //
                  Visibility(
                    visible: _isPromoHeaderVisible,
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Transform.translate(
                        offset: Offset(0, isMobile ? 54 : 55),
                        child: SizedBox(
                          width: isMobile ? 325 : 1196,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                'Don’t have the\nKnowsy board yet?',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isMobile ? 25 : 28,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Slackey-Regular',
                                  height: 1.5,
                                  foreground: Paint()
                                    ..style = ui.PaintingStyle.stroke
                                    ..strokeWidth = isMobile ? 1 : 1
                                    ..color = Colors.black,
                                ),
                              ),
                              Text(
                                'Don’t have the\nKnowsy board yet?',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: isMobile ? 25 : 28,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: 'Slackey-Regular',
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: Offset(0, isMobile ? 175 : 158),
                      child: SizedBox(
                        width: isMobile ? 220 : 1168,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'Grab yours and join the fun!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isMobile ? 19.5 : 20,
                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                                foreground: Paint()
                                  ..style = PaintingStyle.stroke
                                  ..strokeWidth = 0.8
                                  ..color = Colors.black,
                              ),
                            ),
                            Text(
                              'Grab yours and join the fun!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: isMobile ? 19.5 : 20,
                                fontFamily: 'AnnieUseYourTelescope-Regular',
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: Offset(0, isMobile ? 263 : 218),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: RawMaterialButton(
                          onPressed: () async {
                            final Uri url = Uri.parse(
                              'https://www.thegamecrafter.com/games/knowsy-2025',
                            );

                            if (await canLaunchUrl(url)) {
                              await launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              print('Could not launch $url');
                            }
                          },
                          constraints: BoxConstraints(
                            minWidth: isMobile ? 300 : 338,
                            minHeight: 53,
                          ),
                          padding: EdgeInsets.zero,
                          fillColor: const Color(0xFFFCC902),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                'Buy Game',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 21,
                                  fontFamily: 'Slackey-Regular',
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                  foreground: Paint()
                                    ..style = PaintingStyle.stroke
                                    ..strokeWidth = 0.8
                                    ..color = Colors.black,
                                ),
                              ),
                              const Text(
                                'Buy Game',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 21,
                                  fontFamily: 'Slackey-Regular',
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.center,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? -80 : -82,
                        isMobile ? 137.5 : 115,
                      ),
                      child: _imageBox(
                        "assets/introPage/blue avatars 2.png",
                        isMobile ? 80 : 100,
                        isMobile ? 80 : 100,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.center,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? -30 : -21,
                        isMobile ? 135 : 115,
                      ),
                      child: _imageBox(
                        "assets/introPage/yellow avatars 3.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.center,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? 20 : 40,
                        isMobile ? 138.1 : 115,
                      ),
                      child: _imageBox(
                        "assets/introPage/green avatars 2.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.center,
                    child: Transform.translate(
                      offset: Offset(isMobile ? 65 : 95, isMobile ? 134 : 115),
                      child: _imageBox(
                        "assets/introPage/red avatars 2.png",
                        isMobile ? 100 : 110,
                        isMobile ? 95 : 110,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            
             const FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _imageBox(String imagePath, double width, double height) {
    return SizedBox(
      width: width,
      height: height,
      child: Image.asset(imagePath),
    );
  }

  Future<void> _handleEmailTap(BuildContext context) async {
    // If we're on Android or iOS → open the native mail app
    if (Theme.of(context).platform == TargetPlatform.android ||
        Theme.of(context).platform == TargetPlatform.iOS) {
      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: 'knowsy@luverly.shop',
        query: Uri.encodeFull('subject=I have an idea!'),
      );

      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
      } else {
        debugPrint('Could not open the mail client.');
      }
    } else {
      // If we're on Web/Desktop → open Gmail in WebView
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const BuyGameWebView(
            url:
                'https://mail.google.com/mail/?view=cm&fs=1&to=knowsy@luverly.shop&su=I%20have%20an%20idea!',
          ),
        ),
      );
    }
  }

  void _showEmailOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            children: [
              // Title with Stroke
              Center(
                child: Stack(
                  children: [
                    // Stroke Layer
                    Text(
                      "Choose Email Provider",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1.2
                          ..color = Colors.black,
                      ),
                    ),
                    // Fill Layer
                    Text(
                      "Choose Email Provider",
                      style: const TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 22,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),

              // Gmail Option
              ListTile(
                leading: const Icon(Icons.mail, color: Colors.red),
                title: Stack(
                  children: [
                    Text(
                      "Gmail",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1
                          ..color = Colors.red,
                      ),
                    ),
                    const Text(
                      "Gmail",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BuyGameWebView(
                        url:
                            'https://mail.google.com/mail/?view=cm&fs=1&to=knowsy@luverly.shop&su=I%20have%20an%20idea!',
                      ),
                    ),
                  );
                },
              ),

              // Yahoo Mail Option
              ListTile(
                leading: const Icon(
                  Icons.alternate_email,
                  color: Colors.purple,
                ),
                title: Stack(
                  children: [
                    Text(
                      "Yahoo Mail",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1
                          ..color = Colors.purple,
                      ),
                    ),
                    const Text(
                      "Yahoo Mail",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.purple,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BuyGameWebView(
                        url:
                            'https://compose.mail.yahoo.com/?to=knowsy@luverly.shop&subject=I%20have%20an%20idea!',
                      ),
                    ),
                  );
                },
              ),

              // Outlook Option
              ListTile(
                leading: const Icon(Icons.email_outlined, color: Colors.blue),
                title: Stack(
                  children: [
                    Text(
                      "Outlook",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = 1
                          ..color = Colors.blue,
                      ),
                    ),
                    const Text(
                      "Outlook",
                      style: TextStyle(
                        fontFamily: 'AnnieUseYourTelescope-Regular',
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const BuyGameWebView(
                        url:
                            'https://outlook.live.com/mail/0/deeplink/compose?to=knowsy@luverly.shop&subject=I%20have%20an%20idea!',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}

// ========================================================================= //
// ## Step 2: PLACEHOLDER CLASS ##
// This is just a temporary class so that the import for `topic_deck.dart`
// doesn't cause an error. Make sure your actual `topic_deck.dart` file
// is correctly imported.
// ========================================================================= //
