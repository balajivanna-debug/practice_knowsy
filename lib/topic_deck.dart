
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:go_router/go_router.dart';
import 'topics_data.dart';
import 'package:Knowsy/topics_data.dart';

// MODIFIED: Corrected class name to follow Dart conventions.
class topic_deck extends StatelessWidget {
  const topic_deck({super.key});
  @override
  Widget build(BuildContext context) {
    return const Frame27();
  }
}

class Frame27 extends StatefulWidget {

  const Frame27({
    super.key, // CHANGED: Removed the 'required' keyword.
    this.onTopicSelected,
  });

  // CHANGED: Added a '?' to make the function nullable (optional).
  final Function(String title, List<String> options)? onTopicSelected;

  @override
  State<Frame27> createState() => _Frame27State();

}

class _Frame27State extends State<Frame27> {

  // final parentData = TopicsData();
  // ... (all your existing state variables and methods like initState, dispose, etc. remain the same)
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  List<ConnectivityResult> _connectionStatus = [ConnectivityResult.none];
                             bool _isMounted = false;
  
  @override
  void initState() {
    super.initState();
    _isMounted = true;
    _initConnectivity();
    _connectivitySubscription = Connectivity().onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  @override
  void dispose() {
    _isMounted = false;
    _connectivitySubscription.cancel();
    super.dispose();
  }

  Future<void> _initConnectivity() async {
    late List<ConnectivityResult> result;
    try {
      result = await Connectivity().checkConnectivity();
    } catch (e) {
      debugPrint('Could not check connectivity status: $e');
      return;
    }
    if (!_isMounted) {
      return;
    }
    _updateConnectionStatus(result);
  }

  void _updateConnectionStatus(List<ConnectivityResult> result) {
    setState(() {
      _connectionStatus = result;
    });
  }

  @override
  Widget build(BuildContext context) {

    final bool hasInternet = !_connectionStatus.contains(
      ConnectivityResult.none,
    );
    
        final double screenWidth = MediaQuery.of(context).size.width;
    final bool isNarrowAndMobile = screenWidth < 1000;
    
    final logoWidget = SizedBox(
      width: 58,
      height: 56,
      child: Image.asset(
        "assets/introPage/knowsylogo.png",
        fit: BoxFit.contain,
      ),
    );
    
    // final backButtonWidget = RawMaterialButton(
    //   onPressed: () {
    //     // Otherwise, use the original navigation for narrower screens
    //     Navigator.push(
    //       context,
    //       MaterialPageRoute(builder: (context) => const LaunchCardScreen()),
    //     );
    //   },
    //   fillColor: const Color(0xFFFCC902),
    //   elevation: 2.0,
    //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
    //   constraints: const BoxConstraints.tightFor(width: 74.0, height: 42.0),
    //   child: Stack(
    //     alignment: Alignment.center,
    //     children: <Widget>[
    //       Text(
    //         'back',
    //         style: TextStyle(
    //           fontSize: isNarrowAndMobile ? 23 : 25,
    //           fontFamily: 'AnnieUseYourTelescope-Regular',
    //           fontWeight: FontWeight.bold,
    //           foreground: Paint()
    //             ..style = PaintingStyle.stroke
    //             ..strokeWidth = 0.1
    //             ..color = Colors.black,
    //         ),
    //       ),
    //       Text(
    //         'back',
    //         style: TextStyle(
    //           color: Colors.black,
    //           fontSize: isNarrowAndMobile ? 23 : 25,
    //           fontFamily: 'AnnieUseYourTelescope-Regular',
    //           fontWeight: FontWeight.bold,
    //         ),
    //       ),
    //     ],
    //   ),
    // );
    
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: isNarrowAndMobile ? 500 : 1000,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Column(
                      children: [
                        const SizedBox(height: 88),
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'Topic Deck',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                                fontFamily: 'Slackey-Regular',
                                foreground: Paint()
                                  ..style = PaintingStyle.stroke
                                  ..strokeWidth = 1
                                  ..color = Colors.black,
                              ),
                            ),
                            const Text(
                              'Topic Deck',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 30,
                                fontWeight: FontWeight.w400,
                                height: 1.5,
                                fontFamily: 'Slackey-Regular',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 0),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14.0),
                          child: SizedBox(
                            height: 59,
                            width: isNarrowAndMobile ? 280 : 600,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  isNarrowAndMobile
                                      ? 'Tap on a topic from this deck to reveal your card'
                                      : 'Click on a topic from this deck to reveal your card.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isNarrowAndMobile ? 20 : 22,
                                    fontWeight: FontWeight.w400,
                                    height: 1,
                                    fontFamily: 'AnnieUseYourTelescope-Regular',
                                    foreground: Paint()
                                      ..style = PaintingStyle.stroke
                                      ..strokeWidth = 0.4
                                      ..color = Colors.black,
                                  ),
                                ),
                                Text(
                                  isNarrowAndMobile
                                      ? 'Tap on a topic from this deck to reveal your card'
                                      : 'Click on a topic from this deck to reveal your card.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isNarrowAndMobile ? 20 : 22,
                                    fontWeight: FontWeight.w400,
                                    height: 1,
                                    fontFamily: 'AnnieUseYourTelescope-Regular',
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: isNarrowAndMobile ? 30 : 0),
                        Expanded(
  child: hasInternet
      ? StreamBuilder<DatabaseEvent>(
          // 1. Fetch the entire 'TopicCards' map once.
          stream: FirebaseDatabase.instance.ref('TopicCards').onValue,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            }

            final data = snapshot.data?.snapshot.value;

            // 2. The data is now a Map, not a List.
            if (data == null || data is! Map) {
              return const Center(
                child: Text('No topics found or data format is incorrect.'),
              );
            }

            // 3. Cast the data and get the topic titles from the map's keys.
            final topicsMap = Map<String, dynamic>.from(data);
            final topicTitles = topicsMap.keys.toList();

            return GridView.builder(
              padding: const EdgeInsets.fromLTRB(25, 4, 25, 25),
              itemCount: topicTitles.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isNarrowAndMobile ? 2 : 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 28.5,
                childAspectRatio: 1.8,
              ),
              itemBuilder: (context, index) {
                final topicTitle = topicTitles[index];

                return TopicGridItem(
                  topicTitle: topicTitle,
                  isNarrowAndMobile: isNarrowAndMobile,
                  onTap: () {
                    // 4. NO new database fetch here. Access the already-fetched map.
                    final topicData = topicsMap[topicTitle];
                    if (topicData == null || topicData is! Map) return;

                    // 5. Extract options directly from the 'topicData' map.
                    final List<String> options = [];
                    for (int i = 1; i <= 5; i++) {
                      // Note: The key is "Item X", not "Items X"
                      options.add(topicData['Item $i']?.toString() ?? '');
                    }

                    if (_isMounted) {
                      widget.onTopicSelected?.call(topicTitle, options);
                    }

                    if (mounted) {
                      if (MediaQuery.of(context).size.width > 1000) {
                        context.go(
                          '/cards/launch/topicdeck/topiccards',
                          extra: {'initialTopicIndex': index},
                        );
                      } else {
                        print("--- Data sent in cardsTextDisplay ---$topicTitle, $options");
                        TopicsData.instance.setTopic(topicTitle, options);
                        context.go('/cards/launch/topicdeck/topiccard');
                      }
                    }
                  },
                );
              },
            );
          },
        )
      : const Center(
          child: Text(
            'No Internet Connection.',
            style: TextStyle(
              fontSize: 18,
              color: Colors.black54,
            ),
          ),
        ),
)
                      ],
                    ),
                    Positioned(
                      top: isNarrowAndMobile ? 256 : 230,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Transform.translate(
                            offset: Offset(
                              isNarrowAndMobile ? 14 : -290,
                              isNarrowAndMobile ? -70 : -106,
                            ),
                            child: Image.asset(
                              'assets/introPage/blueAvatars5.png',
                              width: isNarrowAndMobile ? 43 : 90,
                              height: isNarrowAndMobile ? 43 : 90,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Transform.translate(
                            offset: Offset(
                              isNarrowAndMobile ? 0 : -330,
                              isNarrowAndMobile ? -70 : -110,
                            ),
                            child: Image.asset(
                              'assets/introPage/yellowAvatars5.png',
                              width: isNarrowAndMobile ? 43 : 90,
                              height: isNarrowAndMobile ? 43 : 90,
                            ),
                          ),
                          const SizedBox(width: 24),
                          Transform.translate(
                            offset: Offset(
                              isNarrowAndMobile ? 4 : 340,
                              isNarrowAndMobile ? -70 : -110,
                            ),
                            child: Image.asset(
                              'assets/introPage/greenAvatars5.png',
                              width: isNarrowAndMobile ? 43 : 90,
                              height: isNarrowAndMobile ? 43 : 90,
                            ),
                          ),
                          const SizedBox(width: 1),
                          Transform.translate(
                            offset: Offset(
                              isNarrowAndMobile ? -16 : 290,
                              isNarrowAndMobile ? -70 : -107,
                            ),
                            child: Image.asset(
                              'assets/introPage/redAvatars5.png',
                              width: isNarrowAndMobile ? 53 : 95,
                              height: isNarrowAndMobile ? 53 : 95,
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
          Positioned(top: 16, left: 26, child: SafeArea(child: logoWidget)),
          // Positioned(
          //   top: 26,
          //   right: 26,
          //   child: SafeArea(child: backButtonWidget),
          // ),
        ],
      ),
    );

  }

  // MODIFICATION: The old _buildCard and buildCard methods can now be removed.
}

// MODIFICATION: This entire widget has been updated for universal hover/tap feedback.
class TopicGridItem extends StatefulWidget {
  final String topicTitle;
  final bool isNarrowAndMobile;
  final VoidCallback onTap;

  const TopicGridItem({
    super.key,
    required this.topicTitle,
    required this.isNarrowAndMobile,
    required this.onTap,
  });

  @override
  State<TopicGridItem> createState() => _TopicGridItemState();
}

class _TopicGridItemState extends State<TopicGridItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    // The InkWell is now used for all screen sizes.
    // It handles onTap for both touch and mouse clicks.
    // It handles onHover for mouse cursors.
    return InkWell(
      onTap: widget.onTap,
      onHover: (hovering) {
        setState(() {
          _isHovering = hovering;
        });
      },
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          // This is the main card content
          _buildCardContent(),

          // This border appears only when a mouse cursor is hovering over the widget.
          if (_isHovering)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF89B8DF), // Your custom color
                  width: 6, // Your border size
                ),
              ),
            ),
        ],
      ),
    );
  }

  // This helper method remains unchanged.
  Widget _buildCardContent() {
    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/introPage/backPaperTopics.png',
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Positioned.fill(
              top: 4,
              left: 12,
              right: 12,
              bottom: 4,
              child: Center(
                child: Text(
                  widget.topicTitle,
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: widget.isNarrowAndMobile ? 17 : 21,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: 'Slackey-Regular',
                    height: 1.3,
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
