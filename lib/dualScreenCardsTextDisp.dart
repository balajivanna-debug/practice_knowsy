// lib/knowsy_main_screens.dart

import 'package:Knowsy/LaunchCardScreen.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:firebase_database/firebase_database.dart';

// ############################################################################
// #
// #   DUAL SCREEN: MASTER-DETAIL VIEW
// #
// ############################################################################

class DualScreenCardsTextDisp extends StatefulWidget {
  final int initialTopicIndex;
  const DualScreenCardsTextDisp({super.key, required this.initialTopicIndex});

  @override
  State<DualScreenCardsTextDisp> createState() =>
      _DualScreenCardsTextDispState();
}

class _DualScreenCardsTextDispState extends State<DualScreenCardsTextDisp> {
  String _selectedTopicTitle = "";
  List<String> _selectedOptions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchTopicData(widget.initialTopicIndex);
  }

  // MODIFICATION: Fetches the entire 'TopicCards' map to find the initial topic by its index.
  Future<void> _fetchTopicData(int index) async {
    if (!mounted) return;
    setState(() => _isLoading = true);
    try {
      final event = await FirebaseDatabase.instance.ref('TopicCards').once();
      if (event.snapshot.exists && event.snapshot.value is Map) {
        final allTopicsMap =
            Map<String, dynamic>.from(event.snapshot.value as Map);
        final topicTitles = allTopicsMap.keys.toList();

        if (index >= 0 && index < topicTitles.length) {
          final title = topicTitles[index];
          final topicData = allTopicsMap[title] as Map;
          final options = [
            for (int i = 1; i <= 5; i++) topicData['Item $i']?.toString() ?? '',
          ];
          _updateSelectedTopic(title, options);
        } else {
          _showError("Topic Index Out of Bounds");
        }
      } else {
        _showError("Topics Not Found or Invalid Format");
      }
    } catch (e) {
      _showError("Error Loading Data");
    }
  }

  void _onTopicSelected(String title, List<String> options) {
    setState(() {
      _selectedTopicTitle = "";
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        _updateSelectedTopic(title, options);
      }
    });
  }

  void _updateSelectedTopic(String title, List<String> options) {
    if (mounted) {
      setState(() {
        _selectedTopicTitle = title;
        _selectedOptions = options;
        _isLoading = false;
      });
    }
  }

  void _showError(String message) {
    if (mounted) {
      setState(() {
        _isLoading = false;
        _selectedTopicTitle = message;
        _selectedOptions = [];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 1000) {
            return _isLoading
                ? const Center(child: CircularProgressIndicator())
                : CardsTextDisplay(
                    topicTitle: _selectedTopicTitle,
                    options: _selectedOptions,
                  );
          } else {
            return Row(
              children: [
                Expanded(
                  flex: 1,
                  child: Stack(
                    children: [
                      TopicDeckSelector(
                        onTopicSelected: _onTopicSelected,
                        initialTopicIndex: widget.initialTopicIndex,
                      ),
                      Positioned(
                        left: 15,
                        top: 20,
                        child: Container(
                          width: 58,
                          height: 56,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                "assets/introPage/knowsylogo.png",
                              ),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
                const VerticalDivider(width: 0, thickness: 0),
                Expanded(
                  flex: 1,
                  child: Stack(
                    children: [
                      _isLoading
                          ? const Center(child: CircularProgressIndicator())
                          : CardsTextDisplay(
                              topicTitle: _selectedTopicTitle,
                              options: _selectedOptions,
                            ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}

//############################################################################
//#
//#   WIDGETS FOR DUAL SCREEN
//#
//############################################################################

class TopicDeckSelector extends StatefulWidget {
  final Function(String title, List<String> options) onTopicSelected;
  final int initialTopicIndex;
  const TopicDeckSelector({
    super.key,
    required this.onTopicSelected,
    this.initialTopicIndex = 0,
  });

  @override
  State<TopicDeckSelector> createState() => _TopicDeckSelectorState();
}

class _TopicDeckSelectorState extends State<TopicDeckSelector> {
  // MODIFICATION: Stream now points to 'TopicCards'
  late final Stream<DatabaseEvent> _topicsStream;
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _topicsStream = FirebaseDatabase.instance.ref('TopicCards').onValue;
    _selectedIndex = widget.initialTopicIndex;
  }

  // MODIFICATION: Logic adapted for a Map of topics.
  void _selectTopic(int index, Map topicsMap) {
    setState(() {
      _selectedIndex = index;
    });

    final topicTitle = topicsMap.keys.toList()[index];
    final optionsData = topicsMap[topicTitle] as Map;
    final options = [
      for (int i = 1; i <= 5; i++) optionsData['Item $i']?.toString() ?? '',
    ];

    widget.onTopicSelected(topicTitle, options);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 44),
          Stack(
            children: [
              // Stroke (outline)
              Text(
                'Topic Deck',
                style: TextStyle(
                  fontSize: 27,
                  fontFamily: 'Slackey-Regular',
                  foreground: Paint()
                    ..style = PaintingStyle.stroke
                    ..strokeWidth = 2
                    ..color = Colors.black, // outline color
                ),
              ),
              // Fill
              const Text(
                'Topic Deck',
                style: TextStyle(
                  fontSize: 27,
                  fontFamily: 'Slackey-Regular',
                  color: Colors.black, // fill color
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: StreamBuilder<DatabaseEvent>(
              stream: _topicsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    !snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData ||
                    snapshot.data?.snapshot.value == null) {
                  return const Center(child: Text('No topics found.'));
                }

                final data = snapshot.data!.snapshot.value;
                // MODIFICATION: Data is now expected to be a Map.
                if (data is! Map) {
                  return const Center(child: Text('Invalid data format.'));
                }

                final topicsMap = data;
                final topicTitles = topicsMap.keys.toList();

                return GridView.builder(
                  padding: const EdgeInsets.fromLTRB(100, 4, 100, 100),
                  itemCount: topicTitles.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.8,
                  ),
                  itemBuilder: (context, index) {
                    final topicTitle = topicTitles[index];

                    return TopicGridItem(
                      topicTitle: topicTitle,
                      isNarrow: false,
                      isSelected: index == _selectedIndex,
                      onTap: () {
                        _selectTopic(index, topicsMap);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class TopicGridItem extends StatefulWidget {
  final String topicTitle;
  final bool isNarrow;
  final bool isSelected;
  final VoidCallback onTap;
  const TopicGridItem({
    super.key,
    required this.topicTitle,
    required this.isNarrow,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<TopicGridItem> createState() => _TopicGridItemState();
}

class _TopicGridItemState extends State<TopicGridItem> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      onHover: (hovering) => setState(() => _isHovering = hovering),
      borderRadius: BorderRadius.circular(16),
      child: Stack(
        children: [
          Container(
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
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(
                      widget.topicTitle,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: widget.isNarrow ? 17 : 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'Slackey-Regular',
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Hover border
          if (_isHovering)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF89B8DF), width: 6),
              ),
            ),

          // Selection layer
          if (widget.isSelected)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: const Color(0x4989B8DF), // Semi-transparent blue
                border: Border.all(color: const Color(0xFF89B8DF), width: 6.0),
              ),
            ),
        ],
      ),
    );
  }
}

// ===========================================================================
// STATIC LAYOUT WIDGET BELOW (No changes needed here)
// ===========================================================================

class CardsTextDisplay extends StatefulWidget {
  final String topicTitle;
  final List<String> options;

  const CardsTextDisplay({
    super.key,
    required this.topicTitle,
    required this.options,
  });

  @override
  State<CardsTextDisplay> createState() => _CardsTextDisplayState();
}
class _CardsTextDisplayState extends State<CardsTextDisplay>
    with SingleTickerProviderStateMixin {
  late PageController _pageController;
  late final AnimationController _flipAnimationController;
  late final Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 1);
    _flipAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _flipAnimationController.value = 1.0;
    _flipAnimation = Tween<double>(begin: 0, end: math.pi).animate(
      CurvedAnimation(
        parent: _flipAnimationController,
        curve: Curves.easeInOut,
      ),
    );

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _flipAnimationController.reverse();
    });
  }

  @override
  void didUpdateWidget(covariant CardsTextDisplay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.topicTitle != oldWidget.topicTitle) {
      if (widget.topicTitle.isEmpty) {
        _flipAnimationController.duration = const Duration(milliseconds: 300);
        _flipAnimationController.forward();
      } else {
        _flipAnimationController.duration = const Duration(milliseconds: 1800);
        _flipAnimationController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _flipAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: MediaQuery.of(context).size.height,
        color: const Color(0x4989B8DF),
        child: SingleChildScrollView(
          child: Center(
            child: SizedBox(
              width: 490,
              child: Column(
                children: [
                  const SizedBox(height: 44),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        'Knowsy Time!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 27,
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
                          fontSize: 27,
                          fontFamily: 'Slackey-Regular',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        'Match the vibe!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20,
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
                          fontFamily: 'AnnieUseYourTelescope-Regular',
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 0),
                  SizedBox(
                    height: 620,
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: 1,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 67.8, vertical: 63.5),
                          child: _buildFlippableCard(context),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFlippableCard(BuildContext context) {
    return AnimatedBuilder(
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
    );
  }

  Widget _buildCardFront(BuildContext context) {
    final List<Map<String, dynamic>> rowStyles = [
      {"image": "assets/introPage/Rectangle.png", "imgWidth": 20.08, "imgHeight": 19.2, "fontSize": 23.74},
      {"image": "assets/introPage/fullSphere.png", "imgWidth": 24.8, "imgHeight": 23.8, "fontSize": 23.74},
      {"image": "assets/introPage/Polygon.png", "imgWidth": 25.8, "imgHeight": 25.8, "fontSize": 23.74},
      {"image": "assets/introPage/RectangleRotated.png", "imgWidth": 27.3, "imgHeight": 27.3, "fontSize": 23.74},
      {"image": "assets/introPage/halfSphere.png", "imgWidth": 26.4, "imgHeight": 26.4, "fontSize": 23.74},
    ];
    final List<Map<String, dynamic>> rowItems = [];
    for (int i = 0; i < 5; i++) {
      rowItems.add({
        ...rowStyles[i],
        "text": (widget.options.length > i) ? widget.options[i] : "",
      });
    }
    final List<Color> bgColors = [
      const Color(0xFF89B8DF), const Color(0xFFFCC902), const Color(0xFFE9A6E5),
      const Color(0xFF84D2B8), const Color(0xFFEE918B),
    ];
    return Container(
      height: 463,
      width: 354.4,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(29),
        color: Colors.white,
        boxShadow: const [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(29),
        child: Stack(
          children: [
            Image.asset('assets/introPage/whitePaper.png', fit: BoxFit.cover, width: 294, height: 400),
            Transform.translate(offset: const Offset(0, -29), child: Image.asset('assets/introPage/backPaper.png', fit: BoxFit.contain, width: 391, height: 184.7)),
            Transform.translate(offset: const Offset(229, 93), child: Transform.rotate(angle: 0.04 * math.pi / 180, child: Image.asset('assets/mainDart_File/sfety_Pin.png', fit: BoxFit.cover, width: 124, height: 60))),
            Positioned(top: 12, left: 28, right: 28, child: SizedBox(width: 328, height: 108, child: Center(child: Text(widget.topicTitle, textAlign: TextAlign.center, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 22.5, fontWeight: FontWeight.bold, color: Colors.black, fontFamily: 'Slackey-Regular', height: 1.3))))),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Transform.translate(
                offset: const Offset(0, 141),
                child: LayoutBuilder(builder: (context, constraints) {
                  double rowWidth = 276;
                  return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: rowItems.asMap().entries.map((entry) {
                    final int rowIndex = entry.key;
                    final row = entry.value;
                    return Padding(padding: const EdgeInsets.only(bottom: 13.46), child: Center(child: Container(width: rowWidth, height: 48.8, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6), decoration: BoxDecoration(color: bgColors[rowIndex % bgColors.length], borderRadius: BorderRadius.circular(40)), child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                      Padding(padding: const EdgeInsets.only(left: 8.0, bottom: 2.0), child: SizedBox(width: row['imgWidth'], height: row['imgHeight'], child: ClipRRect(child: Image.asset(row['image'], fit: BoxFit.contain)))),
                      const SizedBox(width: 10),
                      Expanded(child: Stack(alignment: Alignment.centerLeft, children: [
                        Text(row['text'], style: TextStyle(fontSize: row['fontSize'], fontFamily: 'AnnieUseYourTelescope-Regular', foreground: Paint()..style = PaintingStyle.stroke..strokeWidth = 1..color = Colors.black), maxLines: 2, overflow: TextOverflow.ellipsis),
                        Text(row['text'], style: TextStyle(color: Colors.black, fontSize: row['fontSize'], fontFamily: 'AnnieUseYourTelescope-Regular'), maxLines: 2, overflow: TextOverflow.ellipsis),
                      ])),
                    ]))));
                  }).toList());
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(BuildContext context) {
    const double cardWidth = 354.4;
    const double cardHeight = 463;
    return Container(
      height: cardHeight,
      width: cardWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF89B8DF),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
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