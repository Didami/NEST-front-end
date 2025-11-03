import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nest_front_end/helpers/constants.dart';
import 'package:nest_front_end/helpers/date_service.dart';
import 'package:nest_front_end/pages/home_page.dart';
import 'package:nest_front_end/pages/suggestions_page.dart';

class ParentPage extends StatefulWidget {
  const ParentPage({super.key});

  @override
  State<ParentPage> createState() => _ParentPageState();
}

class _ParentPageState extends State<ParentPage> {
  int _currentIndex = 0;
  late final PageController pageController;

  final GlobalKey<HomePageState> homePageKey = GlobalKey<HomePageState>();

  @override
  void initState() {
    pageController = PageController(initialPage: _currentIndex);
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void jumpToPage(int page) {
    // CURRENTLY DISABLE INDEX == 1
    if (page == 1) return;

    setState(() {
      _currentIndex = page;
    });
    pageController.animateToPage(
      page,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(0),
        child: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle(
            statusBarBrightness: Brightness.dark,
            statusBarIconBrightness: Brightness.light,
          ),
        ),
      ),
      backgroundColor: daintree,
      body: SafeArea(
        top: true,
        bottom: false,
        child: Stack(
          children: [
            // ===== CONTENT =====
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // ===== NAV BAR =====
                _navBar(),

                // === PAGE VIEW ===
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 2,
                    itemBuilder: (context, index) {
                      return AnimatedBuilder(
                        animation: pageController,
                        builder: (context, child) {
                          double value = 1.0;
                          double opacity = 1.0;

                          if (pageController.position.haveDimensions) {
                            double page =
                                pageController.hasClients &&
                                    pageController.position.haveDimensions
                                ? pageController.page!
                                : pageController.initialPage.toDouble();

                            value = (1 - ((page - index).abs() * 0.2))
                                .clamp(0.8, 1.0)
                                .toDouble();
                            opacity = (1 - (page - index).abs())
                                .clamp(0.0, 1.0)
                                .toDouble();
                          }

                          return Transform.scale(
                            scale: value,
                            child: Opacity(
                              opacity: opacity,
                              child: _buildPage(index),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),

            // ===== TAB BAR =====
            _tabBar(size),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    return index == 0 ? HomePage(key: homePageKey) : SuggestionsPage();
  }

  Widget _navBar() {
    return Padding(
      padding: EdgeInsetsGeometry.only(
        left: standardSpacing,
        right: standardSpacing,
        top: standardSpacing,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset('assets/images/glyph.png', height: 48),
                  SizedBox(width: 18),
                  AutoSizeText(
                    'NEST',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Image.asset('assets/images/settings.png', height: 32),
            ],
          ),
          SizedBox(height: standardSpacing),
          Text(
            DateService.navBarDate(),
            style: TextStyle(
              color: emerald,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Positioned _tabBar(Size size) {
    return Positioned(
      bottom: standardSpacing,
      left: safeSpacing,
      right: safeSpacing,
      height: size.height / 7,
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: safeSpacing),
            decoration: BoxDecoration(
              color: deepsea,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(color: daintree, blurRadius: 10, spreadRadius: 2),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _tabBarButton(index: 0, iconName: 'house'),
                GestureDetector(
                  onTap: () {
                    homePageKey.currentState?.generateRandomProfile();
                  },
                  child: Container(
                    height: constraints.maxHeight - doubleSpacing,
                    width: constraints.maxHeight - doubleSpacing,
                    decoration: BoxDecoration(
                      color: emerald,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset('assets/images/bolt.png', height: 28),
                    ),
                  ),
                ),
                _tabBarButton(index: 1, iconName: 'bulb'),
              ],
            ),
          );
        },
      ),
    );
  }

  GestureDetector _tabBarButton({
    required int index,
    required String iconName,
  }) {
    return GestureDetector(
      onTap: () => jumpToPage(index),
      child: Image.asset(
        'assets/images/$iconName${_currentIndex == index ? '-fill' : ''}.png',
        height: 28,
      ),
    );
  }
}
