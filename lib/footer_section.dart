import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui' as ui;

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  Widget _imageBox(String path, double width, double height) {
    return Image.asset(path, width: width, height: height, fit: BoxFit.contain);
  }

  Widget _socialIconButton(String assetPath, String url, double size) {
    return RawMaterialButton(
      onPressed: () async {
        final Uri uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
        } else {
          print('Could not launch $uri');
        }
      },
      constraints: BoxConstraints(minWidth: size, minHeight: size),
      padding: EdgeInsets.zero,
      shape: const CircleBorder(),
      child: Image.asset(assetPath, width: size, height: size, fit: BoxFit.contain),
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

  Widget _footerTextSection(BuildContext context, bool isMobile, bool isDesktop) {
    return Column(
      crossAxisAlignment: isDesktop ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        // Main heading with different text for different breakpoints
        Stack(
          alignment: isDesktop ? Alignment.centerLeft : Alignment.center,
          children: [
            Text(
              isMobile 
                ? 'Psst… We\'re just\ngetting started.\nGetting nosier by\nthe minute (and\nloving it).'
                : isDesktop 
                  ? 'Psst… We\'re just getting started. Getting\nnosier by the minute (and loving it).'
                  : 'Psst… We\'re just\ngetting started.\nGetting nosier by the\nminute (and loving it).',
              textAlign: isDesktop ? TextAlign.left : TextAlign.center,
              style: TextStyle(
                fontSize: isMobile ? 25 : 32,
                fontWeight: FontWeight.w500,
                fontFamily: 'Slackey-Regular',
                height: 1.5,
                foreground: Paint()
                  ..style = ui.PaintingStyle.stroke
                  ..strokeWidth = 1
                  ..color = Colors.black,
              ),
              softWrap: true,
            ),
            Text(
              isMobile 
                ? 'Psst… We\'re just\ngetting started.\nGetting nosier by\nthe minute (and\nloving it).'
                : isDesktop 
                  ? 'Psst… We\'re just getting started. Getting\nnosier by the minute (and loving it).'
                  : 'Psst… We\'re just\ngetting started.\nGetting nosier by the\nminute (and loving it).',
              textAlign: isDesktop ? TextAlign.left : TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                fontSize: isMobile ? 25 : 32,
                fontWeight: FontWeight.w500,
                fontFamily: 'Slackey-Regular',
                height: 1.5,
              ),
              softWrap: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        
        // Subtext with email - different formatting for each breakpoint
        RichText(
          textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: isMobile
                  ? 'Got a fun question idea? We\'re all ears\n(and giggles).\nSlide into our inbox: '
                  : isDesktop
                    ? 'Got a fun question idea? We\'re all ears (and giggles).\nSlide into our inbox: '
                    : 'Got a fun question idea? We\'re all ears (and giggles).\nSlide into our inbox: ',
                style: const TextStyle(
                  fontSize: 20,
                  fontFamily: 'AnnieUseYourTelescope-Regular',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: Colors.black,
                ),
              ),
              TextSpan(
                text: 'knowsy@luverly.shop',
                style: const TextStyle(
                  fontSize: 20,
                  fontFamily: 'AnnieUseYourTelescope-Regular',
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF13951C),
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF13951C),
                ),
                recognizer: TapGestureRecognizer()
                  ..onTap = () async {
                    final Uri emailUri = Uri(
                      scheme: 'mailto',
                      path: 'knowsy@luverly.shop',
                      query: Uri.encodeFull('subject=I have an idea!'),
                    );
                    if (await canLaunchUrl(emailUri)) {
                      await launchUrl(emailUri);
                    } else {
                      print('Could not open mail client');
                    }
                  },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcons(double size) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _socialIconButton('assets/mainDart_File/Instagram.png', 'https://www.instagram.com/knowsy.game?igsh=MW1saDhlMXVlbzV0Zg%3D%3D&utm_source=qr', size),
        const SizedBox(width: 8),
        _socialIconButton('assets/mainDart_File/Youtube.png', 'https://www.youtube.com/channel/UC6kccwsEARtKxQpWJWZbf-A', size),
        const SizedBox(width: 8),
        _socialIconButton('assets/mainDart_File/messagesSMIcon.png', 'https://www.twitch.tv/knowsy_luverly', size),
        const SizedBox(width: 8),
        _socialIconButton('assets/mainDart_File/Redit.png', 'https://www.reddit.com/r/Knowsy/', size),
        const SizedBox(width: 8),
        _socialIconButton('assets/mainDart_File/pinInterest.png', 'https://in.pinterest.com/knowsy_luverly/', size),
      ],
    );
  }

  Widget _buildFooterLinks(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _footerLinkButton('Privacy Policy', () => context.go('/privacypolicy')),
        const SizedBox(width: 24),
        _footerLinkButton('Terms of Service', () => context.go('/terms')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 537;
    final isTablet = screenWidth >= 537 && screenWidth < 1000;
    final isDesktop = screenWidth >= 1000;
    final double iconSize = isTablet ? 32 : 24;

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE9A6E5).withOpacity(0.6),
      ),
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : (isTablet ? 40 : 60),
            vertical: isMobile ? 30 : (isTablet ? 40 : 80), // Increased vertical padding
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Logo and text section
                if (isDesktop) ...[
                  // Desktop: Logo on left, text on right with proper spacing
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: _imageBox('assets/mainDart_File/knowsyLogo.png', 70, 70),
                      ),
                      const SizedBox(width: 40),
                      Expanded(
                        child: _footerTextSection(context, false, true),
                      ),
                    ],
                  ),
                ] else ...[
                  // Mobile/Tablet: Logo on top, text below (centered)
                  Column(
                    children: [
                      _imageBox(
                        'assets/mainDart_File/knowsyLogo.png',
                        isMobile ? 100 : 90,
                        isMobile ? 100 : 90,
                      ),
                      SizedBox(height: isMobile ? 20 : 20), // Increased spacing after logo
                      _footerTextSection(context, isMobile, false),
                    ],
                  ),
                ],
                
                SizedBox(height: isMobile ? 30 : (isTablet ? 40 : 60)), // Increased spacing before divider
                
                // Divider line
                Container(
                  width: double.infinity,
                  height: 1,
                  color: Colors.black,
                ),
                
                const SizedBox(height: 20),
                
                // Bottom section with responsive layouts
                if (isDesktop) ...[
                  // Desktop: Copyright and links on left, social icons on right
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side: Copyright and links
                      Row(
                        children: [
                          const Text(
                            '© 2025 Luverly. All rights reserved. Keep it classy (or don\'t).',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontFamily: 'Roboto-Regular',
                              fontWeight: FontWeight.w400,
                              height: 1.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(width: 20),
                          _buildFooterLinks(context),
                        ],
                      ),
                      // Right side: Social icons
                      _buildSocialIcons(iconSize),
                    ],
                  ),
                ] else ...[
                  // Mobile and Tablet: All elements centered and stacked vertically
                  Column(
                    children: [
                      const Text(
                        '© 2025 Luverly. All rights reserved. Keep it classy (or don\'t).',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontFamily: 'Roboto-Regular',
                          fontWeight: FontWeight.w400,
                          height: 1.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 20),
                      _buildFooterLinks(context),
                      SizedBox(height: isMobile ? 45 : 45), // Increased spacing after links
                      _buildSocialIcons(iconSize),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}