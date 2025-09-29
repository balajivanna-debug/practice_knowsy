import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui' as ui; // Alias for dart:ui to avoid conflict with ui.Image
import 'package:firebase_database/firebase_database.dart';
// import 'package:go_router/go_router.dart';

class StrokeText extends StatelessWidget {
  
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final String fontFamily;
  final Color strokeColor;
  final Color fillColor;
  final double strokeWidth;
  final double? height;
  final FontStyle? fontStyle;
  final TextAlign? textAlign;

  const StrokeText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.fontFamily,
    this.fontWeight = FontWeight.normal,
    this.strokeColor = Colors.black,
    this.fillColor = Colors.black,
    this.strokeWidth = 1.5,
    this.height,
    this.fontStyle,
    this.textAlign,
  });

  TextStyle get textStyle => TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    fontFamily: fontFamily,
    color: fillColor, // The actual text color for the fill layer
    height: height,
    fontStyle: fontStyle,
  );

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Text(
          text,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            fontFamily: fontFamily,
            fontStyle: fontStyle,
            height: height,
            foreground: Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = strokeWidth
              ..color = strokeColor,
          ),
        ),
        Text(
          text,
          textAlign: textAlign,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: fontWeight,
            fontFamily: fontFamily,
            fontStyle: fontStyle,
            height: height,
            color: fillColor,
          ),
        ),
      ],
    );
  }
}

// Add this to your class
final TextEditingController _emailController = TextEditingController();
final DatabaseReference _dbRef = FirebaseDatabase.instance.ref("emails");

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  // --- Font and Size Configuration (Centralized) ---
  static const String headingFontFamily = 'Slackey-Regular';
  static const String bodyFontFamily = 'AnnieUseYourTelescope-Regular';
  static double h1FontSize = 28.0;
  static double h2FontSize = 24.0;
  static const double h3FontSize = 20.0;
  static double bodyFontSize = 16.0;
  static double listItemFontSize = 16.0;
  // --- End Font and Size Configuration ---

  @override
  Widget build(BuildContext context) {
    // Determine responsive parameters once at the top of the build method
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 537;
    final bool isNarrow = screenWidth < 1000;
    bodyFontSize = isMobile ? 16.0 : 20;
    h1FontSize = isMobile ? 20 : 28.0;
    h2FontSize = isMobile ? 20 : 24.0;
    listItemFontSize = isMobile ? 16.0 : 20;

    // --- Define StrokeText helper functions LOCALLY within build method ---
    StrokeText heading1(String text) => StrokeText(
      text: text,
      fontSize: h1FontSize,
      // fontWeight: FontWeight.bold,
      fontFamily: headingFontFamily,
      strokeColor: Colors.black,
      fillColor: Colors.black,
      strokeWidth: 0.4,
    );

    StrokeText heading2(String text) => StrokeText(
      text: text,
      fontSize: h2FontSize,
      // fontWeight: FontWeight.bold,
      fontFamily: headingFontFamily,
      strokeColor: Colors.black,
      fillColor: Colors.black,
      strokeWidth: 0.4,
    );

    // --- Standard TextStyle definitions (for non-stroke text) ---
    final TextStyle regularBodyTextStyle = TextStyle(
      fontSize: bodyFontSize,
      fontFamily: bodyFontFamily,
      color: Colors.black,
      height: 1.4,
    );

    // 🔹 Dummy imageBox method (NOW A LOCAL FUNCTION IN build)
    Widget _imageBox(String path, double width, double height) {
      return Image.asset(
        path,
        width: width,
        height: height,
        fit: BoxFit.contain,
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56.0),
        child: AppBar(
          backgroundColor: const Color(0xFF89B8DF),
          elevation: 0,
          automaticallyImplyLeading: false,
          title: LayoutBuilder(
            builder: (context, constraints) {
              final bool isMobileAppBar =
                  constraints.maxWidth <
                  537; // Scoped for app bar's specific constraints
              return Row(
                mainAxisAlignment: isMobileAppBar
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      left: isMobileAppBar ? 12.0 : 0.0,
                      top: isMobileAppBar ? 6.0 : 4.7,
                    ),
                    child: Container(
                      width: isMobileAppBar ? 34.0 : 49.0,
                      height: isMobileAppBar ? 34.0 : 49.0,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/mainDart_File/knowsyLogo.png',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  // TextButton(
                  //   onPressed: () => Navigator.pop(context),
                  //   style: TextButton.styleFrom(
                  //     padding: EdgeInsets.zero,
                  //     minimumSize: Size.zero,
                  //     tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  //   ),
                  //   child: Text(
                  //     // Standard Text widget for navigation title
                  //     'Home Page',
                  //     style: TextStyle(
                  //       color: Colors.white,
                  //       fontSize: isMobileAppBar ? 12 : 14,
                  //       fontFamily: 'Slackey-Regular',
                  //       fontWeight: FontWeight.w400,
                  //       height: 1.5,
                  //     ),
                  //   ),
                  // ),
                ],
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.center, // X=0, Y=0 (center)
              child: Image.asset(
                'assets/mainDart_File/knowsyTextFull.png',
                width: 300,
                height: 190,
                fit: BoxFit.contain,
              ),
            ),
            // --- Terms of Service Content Area ---
            Padding(
              padding: EdgeInsets.all(isMobile ? 35 : 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: heading1('Terms of Service')),
                  const SizedBox(height: 78),

                  heading2('OVERVIEW'),
                  const SizedBox(height: 16),
                  Text(
                    'This website is operated by luverly. Throughout the site, the terms “we”, “us” and “our” refer to luverly. luverly offers this website, including all information, tools and Services available from this site to you, the user, conditioned upon your acceptance of all terms, conditions, policies and notices stated here.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'By visiting our site and/ or purchasing something from us, you engage in our “Service” and agree to be bound by the following terms and conditions (“Terms of Service”, “Terms”), including those additional terms and conditions and policies referenced herein and/or available by hyperlink. These Terms of Service apply to all users of the site, including without limitation users who are browsers, vendors, customers, merchants, and/ or contributors of content.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please read these Terms of Service carefully before accessing or using our website. By accessing or using any part of the site, you agree to be bound by these Terms of Service. If you do not agree to all the terms and conditions of this agreement, then you may not access the website or use any Services. If these Terms of Service are considered an offer, acceptance is expressly limited to these Terms of Service.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Any new features or tools which are added to the current store shall also be subject to the Terms of Service. You can review the most current version of the Terms of Service at any time on this page. We reserve the right to update, change or replace any part of these Terms of Service by posting updates and/or changes to our website. It is your responsibility to check this page periodically for changes. Your continued use of or access to the website following the posting of any changes constitutes acceptance of those changes.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our store is hosted on Shopify Inc. They provide us with the online e-commerce platform that allows us to sell our products and Services to you.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 1 - ONLINE STORE TERMS'),
                  const SizedBox(height: 16),
                  Text(
                    'By agreeing to these Terms of Service, you represent that you are at least the age of majority in your state or province of residence, or that you are the age of majority in your state or province of residence and you have given us your consent to allow any of your minor dependents to use this site.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You may not use our products for any illegal or unauthorized purpose nor may you, in the use of the Service, violate any laws in your jurisdiction (including but not limited to copyright laws).',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You must not transmit any worms or viruses or any code of a destructive nature.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'A breach or violation of any of the Terms will result in an immediate termination of your Services.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 2 - GENERAL CONDITIONS'),
                  const SizedBox(height: 16),
                  Text(
                    'We reserve the right to refuse service to anyone for any reason at any time.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You understand that your content (not including credit card information), may be transferred unencrypted and involve (a) transmissions over various networks; and (b) changes to conform and adapt to technical requirements of connecting networks or devices. Credit card information is always encrypted during transfer over networks.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You agree not to reproduce, duplicate, copy, sell, resell or exploit any portion of the Service, use of the Service, or access to the Service or any contact on the website through which the service is provided, without express written permission by us.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The headings used in this agreement are included for convenience only and will not limit or otherwise affect these Terms.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2(
                    'SECTION 3 - ACCURACY, COMPLETENESS AND TIMELINESS OF INFORMATION',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'We are not responsible if information made available on this site is not accurate, complete or current. The material on this site is provided for general information only and should not be relied upon or used as the sole basis for making decisions without consulting primary, more accurate, more complete or more timely sources of information. Any reliance on the material on this site is at your own risk.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This site may contain certain historical information. Historical information, necessarily, is not current and is provided for your reference only. We reserve the right to modify the contents of this site at any time, but we have no obligation to update any information on our site. You agree that it is your responsibility to monitor changes to our site.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2(
                    'SECTION 4 - MODIFICATIONS TO THE SERVICE AND PRICES',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Prices for our products are subject to change without notice.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We reserve the right at any time to modify or discontinue the Service (or any part or content thereof) without notice at any time.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We shall not be liable to you or to any third-party for any modification, price change, suspension or discontinuance of the Service.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 5 - PRODUCTS OR SERVICES (if applicable)'),
                  const SizedBox(height: 16),
                  Text(
                    'Certain products or Services may be available exclusively online through the website. These products or Services may have limited quantities and are subject to return or exchange only according to our Return Policy.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We have made every effort to display as accurately as possible the colors and images of our products that appear at the store. We cannot guarantee that your computer monitor\'s display of any color will be accurate.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We reserve the right, but are not obligated, to limit the sales of our products or Services to any person, geographic region or jurisdiction. We may exercise this right on a case-by-case basis. We reserve the right to limit the quantities of any products or Services that we offer. All descriptions of products or product pricing are subject to change at anytime without notice, at the sole discretion of us. We reserve the right to discontinue any product at any time. Any offer for any product or service made on this site is void where prohibited.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We do not warrant that the quality of any products, Services, information, or other material purchased or obtained by you will meet your expectations, or that any errors in the Service will be corrected.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2(
                    'SECTION 6 - ACCURACY OF BILLING AND ACCOUNT INFORMATION',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'We reserve the right to refuse any order you place with us. We may, in our sole discretion, limit or cancel quantities purchased per person, per household or per order. These restrictions may include orders placed by or under the same customer account, the same credit card, and/or orders that use the same billing and/or shipping address. In the event that we make a change to or cancel an order, we may attempt to notify you by contacting the e-mail and/or billing address/phone number provided at the time the order was made. We reserve the right to limit or prohibit orders that, in our sole judgment, appear to be placed by dealers, resellers or distributors.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You agree to provide current, complete and accurate purchase and account information for all purchases made at our store. You agree to promptly update your account and other information, including your email address and credit card numbers and expiration dates, so that we can complete your transactions and contact you as needed.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'For more detail, please review our Returns Policy.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 7 - OPTIONAL TOOLS'),
                  const SizedBox(height: 16),
                  Text(
                    'We may provide you with access to third-party tools over which we neither monitor nor have any control nor input.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You acknowledge and agree that we provide access to such tools ”as is” and “as available” without any warranties, representations or conditions of any kind and without any endorsement. We shall have no liability whatsoever arising from or relating to your use of optional third-party tools.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Any use by you of the optional tools offered through the site is entirely at your own risk and discretion and you should ensure that you are familiar with and approve of the terms on which tools are provided by the relevant third-party provider(s).',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We may also, in the future, offer new Services and/or features through the website (including, the release of new tools and resources). Such new features and/or Services shall also be subject to these Terms of Service.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 8 - THIRD-PARTY LINKS'),
                  const SizedBox(height: 16),
                  Text(
                    'Certain content, products and Services available via our Service may include materials from third-parties.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Third-party links on this site may direct you to third-party websites that are not affiliated with us. We are not responsible for examining or evaluating the content or accuracy and we do not warrant and will not have any liability or responsibility for any third-party materials or websites, or for any other materials, products, or Services of third-parties.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We are not liable for any harm or damages related to the purchase or use of goods, Services, resources, content, or any other transactions made in connection with any third-party websites. Please review carefully the third-party\'s policies and practices and make sure you understand them before you engage in any transaction. Complaints, claims, concerns, or questions regarding third-party products should be directed to the third-party.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2(
                    'SECTION 9 - USER COMMENTS, FEEDBACK AND OTHER SUBMISSIONS',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'If, at our request, you send certain specific submissions (for example contest entries) or without a request from us you send creative ideas, suggestions, proposals, plans, or other materials, whether online, by email, by postal mail, or otherwise (collectively, \'comments\'), you agree that we may, at any time, without restriction, edit, copy, publish, distribute, translate and otherwise use in any medium any comments that you forward to us. We are and shall be under no obligation (1) to maintain any comments in confidence; (2) to pay compensation for any comments; or (3) to respond to any comments.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We may, but have no obligation to, monitor, edit or remove content that we determine in our sole discretion to be unlawful, offensive, threatening, libelous, defamatory, pornographic, obscene or otherwise objectionable or violates any party’s intellectual property or these Terms of Service.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You agree that your comments will not violate any right of any third-party, including copyright, trademark, privacy, personality or other personal or proprietary right. You further agree that your comments will not contain libelous or otherwise unlawful, abusive or obscene material, or contain any computer virus or other malware that could in any way affect the operation of the Service or any related website. You may not use a false e-mail address, pretend to be someone other than yourself, or otherwise mislead us or third-parties as to the origin of any comments. You are solely responsible for any comments you make and their accuracy. We take no responsibility and assume no liability for any comments posted by you or any third-party.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 10 - PERSONAL INFORMATION'),
                  const SizedBox(height: 16),
                  Text(
                    'Your submission of personal information through the store is governed by our Privacy Policy.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 11 - ERRORS, INACCURACIES AND OMISSIONS'),
                  const SizedBox(height: 16),
                  Text(
                    'Occasionally there may be information on our site or in the Service that contains typographical errors, inaccuracies or omissions that may relate to product descriptions, pricing, promotions, offers, product shipping charges, transit times and availability. We reserve the right to correct any errors, inaccuracies or omissions, and to change or update information or cancel orders if any information in the Service or on any related website is inaccurate at any time without prior notice (including after you have submitted your order).',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We undertake no obligation to update, amend or clarify information in the Service or on any related website, including without limitation, pricing information, except as required by law. No specified update or refresh date applied in the Service or on any related website, should be taken to indicate that all information in the Service or on any related website has been modified or updated.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 12 - PROHIBITED USES'),
                  const SizedBox(height: 16),
                  Text(
                    'In addition to other prohibitions as set forth in the Terms of Service, you are prohibited from using the site or its content:\n(a) for any unlawful purpose; (b) to solicit others to perform or participate in any unlawful acts; (c) to violate any international, federal, provincial or state regulations, rules, laws, or local ordinances; (d) to infringe upon or violate our intellectual property rights or the intellectual property rights of others; (e) to harass, abuse, insult, harm, defame, slander, disparage, intimidate, or discriminate based on gender, sexual orientation, religion, ethnicity, race, age, national origin, or disability; (f) to submit false or misleading information;\n(g) to upload or transmit viruses or any other type of malicious code that will or may be used in any way that will affect the functionality or operation of the Service or of any related website, other websites, or the Internet; (h) to collect or track the personal information of others; (i) to spam, phish, pharm, pretext, spider, crawl, or scrape; (j) for any obscene or immoral purpose; or (k) to interfere with or circumvent the security features of the Service or any related website, other websites, or the Internet. We reserve the right to terminate your use of the Service or any related website for violating any of the prohibited uses.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2(
                    'SECTION 13 - DISCLAIMER OF WARRANTIES; LIMITATION OF LIABILITY',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'We do not guarantee, represent or warrant that your use of our service will be uninterrupted, timely, secure or error-free.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We do not warrant that the results that may be obtained from the use of the service will be accurate or reliable.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You agree that from time to time we may remove the service for indefinite periods of time or cancel the service at any time, without notice to you.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You expressly agree that your use of, or inability to use, the service is at your sole risk. The service and all products and Services delivered to you through the service are (except as expressly stated by us) provided \'as is\' and \'as available\' for your use, without any representation, warranties or conditions of any kind, either express or implied, including all implied warranties or conditions of merchantability, merchantable quality, fitness for a particular purpose, durability, title, and non-infringement.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'In no case shall luverly, our directors, officers, employees, affiliates, agents, contractors, interns, suppliers, service providers or licensors be liable for any injury, loss, claim, or any direct, indirect, incidental, punitive, special, or consequential damages of any kind, including, without limitation lost profits, lost revenue, lost savings, loss of data, replacement costs, or any similar damages, whether based in contract, tort (including negligence), strict liability or otherwise, arising from your use of any of the service or any products procured using the service, or for any other claim related in any way to your use of the service or any product, including, but not limited to, any errors or omissions in any content, or any loss or damage of any kind incurred as a result of the use of the service or any content (or product) posted, transmitted, or otherwise made available via the service, even if advised of their possibility.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Because some states or jurisdictions do not allow the exclusion or the limitation of liability for consequential or incidental damages, in such states or jurisdictions, our liability shall be limited to the maximum extent permitted by law.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 14 - INDEMNIFICATION'),
                  const SizedBox(height: 16),
                  Text(
                    'You agree to indemnify, defend and hold harmless luverly and our parent, subsidiaries, affiliates, partners, officers, directors, agents, contractors, licensors, service providers, subcontractors, suppliers, interns and employees, harmless from any claim or demand, including reasonable attorneys’ fees, made by any third-party due to or arising out of your breach of these Terms of Service or the documents they incorporate by reference, or your violation of any law or the rights of a third-party.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 15 - SEVERABILITY'),
                  const SizedBox(height: 16),
                  Text(
                    'In the event that any provision of these Terms of Service is determined to be unlawful, void or unenforceable, such provision shall nonetheless be enforceable to the fullest extent permitted by applicable law, and the unenforceable portion shall be deemed to be severed from these Terms of Service, such determination shall not affect the validity and enforceability of any other remaining provisions.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 16 - TERMINATION'),
                  const SizedBox(height: 16),
                  Text(
                    'The obligations and liabilities of the parties incurred prior to the termination date shall survive the termination of this agreement for all purposes.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'These Terms of Service are effective unless and until terminated by either you or us. You may terminate these Terms of Service at any time by notifying us that you no longer wish to use our Services, or when you cease using our site.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'If in our sole judgment you fail, or we suspect that you have failed, to comply with any term or provision of these Terms of Service, we also may terminate this agreement at any time without notice and you will remain liable for all amounts due up to and including the date of termination; and/or accordingly may deny you access to our Services (or any part thereof).',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 17 - ENTIRE AGREEMENT'),
                  const SizedBox(height: 16),
                  Text(
                    'The failure of us to exercise or enforce any right or provision of these Terms of Service shall not constitute a waiver of such right or provision.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'These Terms of Service and any policies or operating rules posted by us on this site or in respect to The Service constitutes the entire agreement and understanding between you and us and govern your use of the Service, superseding any prior or contemporaneous agreements, communications and proposals, whether oral or written, between you and us (including, but not limited to, any prior versions of the Terms of Service).',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Any ambiguities in the interpretation of these Terms of Service shall not be construed against the drafting party.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 18 - GOVERNING LAW'),
                  const SizedBox(height: 16),
                  Text(
                    'These Terms of Service and any separate agreements whereby we provide you Services shall be governed by and construed in accordance with the laws of United States.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 19 - CHANGES TO TERMS OF SERVICE'),
                  const SizedBox(height: 16),
                  Text(
                    'You can review the most current version of the Terms of Service at any time at this page.',
                    style: regularBodyTextStyle,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'We reserve the right, at our sole discretion, to update, change or replace any part of these Terms of Service by posting updates and changes to our website. It is your responsibility to check our website periodically for changes. Your continued use of or access to our website or the Service following the posting of any changes to these Terms of Service constitutes acceptance of those changes.',
                    style: regularBodyTextStyle,
                  ),

                  const SizedBox(height: 28),
                  heading2('SECTION 20 - CONTACT INFORMATION'),
                  const SizedBox(height: 16),
                  Text(
                    'Questions about the Terms of Service should be sent to us at knowsy.game@luverly.shop.',
                    style: regularBodyTextStyle,
                  ),
                ],
              ),
            ),
            // --- End Terms of Service Content Area ---

            // --- Remaining sections from your original code (unchanged in content logic) ---
            Container(
              width: double.infinity,
              height:
                  isNarrow &&
                      isMobile // Using top-level `isNarrow` and `isMobile`
                  ? 544
                  : isNarrow
                  ? 504
                  : isMobile
                  ? 544
                  : 400,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0xFF84D2B8).withOpacity(0.46),
              ),
              child: Stack(
                // Replaced inner LayoutBuilder with direct Stack, using top-level isMobile/isNarrow
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(top: isMobile ? 65 : 80),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isMobile ? 285 : 868,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  'Get on the Knowsy \nList!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isMobile ? 25 : 32,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Slackey-Regular',
                                    fontStyle: FontStyle.normal,
                                    height: 1,
                                    foreground: Paint()
                                      ..style = ui.PaintingStyle.stroke
                                      ..strokeWidth = isMobile ? 1 : 1
                                      ..color = const Color(0x00000000),
                                  ),
                                ),
                                Text(
                                  'Get on the Knowsy \nList!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: isMobile ? 25 : 32,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Slackey-Regular',
                                    fontStyle: FontStyle.normal,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Text(
                                  isMobile
                                      ? 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.'
                                      : 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: isMobile ? 19.5 : 20,
                                    fontFamily: 'AnnieUseYourTelescope-Regular',
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                    foreground: Paint()
                                      ..style = PaintingStyle.stroke
                                      ..strokeWidth = 0.8
                                      ..color = Colors.black,
                                  ),
                                ),
                                Text(
                                  isMobile
                                      ? 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.'
                                      : 'Want first dibs on launch dates, fun events, and delightfully nosy updates? Join our newsletter and be the first to get in on the laughs, surprises, and behind-the-scenes fun.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: isMobile ? 19.5 : 20,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'AnnieUseYourTelescope-Regular',
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 50),
                            isNarrow
                                ? Column(
                                    children: [
                                      _emailField(),
                                      const SizedBox(height: 20),
                                      _surrenderButton(context),
                                    ],
                                  )
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      _emailField(),
                                      const SizedBox(width: 30),
                                      _surrenderButton(context),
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
            Container(
              width: double.infinity,
              height: isMobile ? 525 : 375, // Using isMobile from outer scope
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(color: Colors.white),
              child: Stack(
                // Replaced inner LayoutBuilder with direct Stack
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: Offset(0, isMobile ? 54 : 55),
                      child: SizedBox(
                        width: isMobile ? 280 : 1196,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'When you’re done playing nice…',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isMobile ? 25 : 32,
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
                              'When you’re done playing nice…',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: isMobile ? 25 : 32,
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
                  Align(
                    alignment: Alignment.topCenter,
                    child: Transform.translate(
                      offset: Offset(0, isMobile ? 175 : 138),
                      child: SizedBox(
                        width: isMobile ? 220 : 1168,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Text(
                              'Meet Sleazy: the cheeky, 18+ version for your wild side.',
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
                              'Meet Sleazy: the cheeky, 18+ version for your wild side.',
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
                      offset: Offset(0, isMobile ? 303 : 218),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: RawMaterialButton(
                          onPressed: () async {
                            final Uri url = Uri.parse(
                              'https://www.sleazy.game/',
                            );

                            if (await canLaunchUrl(url)) {
                              await launchUrl(
                                url,
                                mode: LaunchMode.externalApplication,
                              );
                            } else {
                              debugPrint('Could not launch $url');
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
                                'Click here to play dirty',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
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
                                'Click here to play dirty',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 20,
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
                  ),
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
                        isMobile ? 80 : 100,
                        isMobile ? 80 : 100,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile
                        ? Alignment.center
                        : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(isMobile ? -30 : -126, isMobile ? 225 : 0),
                      child: _imageBox(
                        "assets/mainDart_File/yellow avatars 3.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile
                        ? Alignment.center
                        : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(isMobile ? 20 : -65, isMobile ? 228.1 : 0),
                      child: _imageBox(
                        "assets/mainDart_File/green avatars 2.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile
                        ? Alignment.center
                        : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(isMobile ? 65 : -10, isMobile ? 224 : -0),
                      child: _imageBox(
                        "assets/mainDart_File/red avatars 2.png",
                        isMobile ? 100 : 110,
                        isMobile ? 95 : 110,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 1000;

                return Container(
                  width: double.infinity,
                  height: isNarrow && isMobile
                      ? 710
                      : isNarrow
                      ? 660.26
                      : isMobile
                      ? 710
                      : 550, // Set a specific height for the container
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE9A6E5).withOpacity(0.6),
                  ),
                  child: Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(top: isMobile ? 40 : 80),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1280),
                        child: SizedBox(
                          width: isMobile ? 300 : 970,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: isNarrow
                                ? CrossAxisAlignment.center
                                : CrossAxisAlignment.start,
                            children: [
                              // Logo + Intro Section
                              SizedBox(
                                width: double.infinity,
                                child: isNarrow
                                    ? Column(
                                        children: [
                                          Container(
                                            width: isMobile ? 80 : 70,
                                            height: isMobile ? 80 : 70,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  'assets/mainDart_File/knowsyLogo.png',
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: isMobile ? 36 : 0),
                                          Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              Text(
                                                'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontSize: isMobile ? 25 : 32,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'Slackey-Regular',
                                                  height: 1.5,
                                                  foreground: Paint()
                                                    ..style =
                                                        PaintingStyle.stroke
                                                    ..strokeWidth = 0.8
                                                    ..color = Colors.black,
                                                ),
                                              ),
                                              Text(
                                                'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: isMobile ? 25 : 32,
                                                  fontWeight: FontWeight.w500,
                                                  fontFamily: 'Slackey-Regular',
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: isMobile ? 26 : 16),
                                        ],
                                      )
                                    : Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            width: 70,
                                            height: 70,
                                            alignment: Alignment.center,
                                            decoration: const BoxDecoration(
                                              image: DecorationImage(
                                                image: AssetImage(
                                                  'assets/mainDart_File/knowsyLogo.png',
                                                ),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Stack(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  children: [
                                                    Text(
                                                      'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                                      textAlign: TextAlign.left,
                                                      style: TextStyle(
                                                        fontSize: isMobile
                                                            ? 25
                                                            : 32,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontFamily:
                                                            'Slackey-Regular',
                                                        height: 1.5,
                                                        foreground: Paint()
                                                          ..style =
                                                              PaintingStyle
                                                                  .stroke
                                                          ..strokeWidth = 1
                                                          ..color =
                                                              Colors.black,
                                                      ),
                                                    ),
                                                    Text(
                                                      'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                                      textAlign: TextAlign.left,
                                                      style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: isMobile
                                                            ? 25
                                                            : 32,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontFamily:
                                                            'Slackey-Regular',
                                                        height: 1.5,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 16),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                              RichText(
                                textAlign: isNarrow
                                    ? TextAlign.center
                                    : TextAlign.left,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          'Got a fun question idea? We’re all ears (and giggles).\nSlide into our inbox: ',
                                      style: TextStyle(
                                        fontSize: isMobile ? 19.5 : 20,
                                        fontFamily:
                                            'AnnieUseYourTelescope-Regular',
                                        fontWeight: FontWeight.w400,
                                        height: 1.5,
                                        color: Colors.black,
                                      ),
                                    ),
                                    TextSpan(
                                      text: 'knowsy.game@luverly.shop',
                                      style: TextStyle(
                                        fontSize: isMobile ? 19.5 : 20,
                                        fontFamily:
                                            'AnnieUseYourTelescope-Regular',
                                        fontWeight: FontWeight.w400,
                                        color: const Color(0xFF13951C),
                                        decoration: TextDecoration.underline,
                                        decorationColor: const Color(
                                          0xFF13951C,
                                        ),
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          final Uri emailUri = Uri(
                                            scheme: 'mailto',
                                            path: 'knowsy.game@luverly.shop',
                                            query: Uri.encodeFull(
                                              'subject=I have an idea!',
                                            ),
                                          );
                                          if (await canLaunchUrl(emailUri)) {
                                            await launchUrl(emailUri);
                                          }
                                        },
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: isMobile ? 70 : 115),
                              // Divider + Footer Links
                              Container(
                                width: double.infinity,

                                decoration: const ShapeDecoration(
                                  shape: RoundedRectangleBorder(
                                    side: BorderSide(
                                      width: 1,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: isMobile ? 10 : 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    _socialIconButton(
                                      'assets/mainDart_File/Instagram.png',
                                      'https://www.instagram.com/knowsy.game?igsh=MW1saDhlMXVlbzV0Zg%3D%3D&utm_source=qr',
                                    ),
                                    const SizedBox(width: 8),
                                    _socialIconButton(
                                      'assets/mainDart_File/Youtube.png',
                                      'https://www.youtube.com/channel/UC6kccwsEARtKxQpWJWZbf-A',
                                    ),
                                    const SizedBox(width: 8),
                                    _socialIconButton(
                                      'assets/mainDart_File/messagesSMIcon.png',
                                      'https://www.twitch.tv/knowsy_luverly',
                                    ),
                                    const SizedBox(width: 8),
                                    _socialIconButton(
                                      'assets/mainDart_File/Redit.png',
                                      'https://www.reddit.com/r/Knowsy/',
                                    ),
                                    const SizedBox(width: 8),
                                    _socialIconButton(
                                      'assets/mainDart_File/pinInterest.png',
                                      'https://in.pinterest.com/knowsy_luverly/',
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              isNarrow
                                  ? Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Text(
                                          '© 2025 Luverly. All rights reserved. Keep it classy (or don’t).',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13,
                                            fontFamily: 'Roboto-Regular',
                                            fontWeight: FontWeight.w400,
                                            height: 1.5,
                                          ),
                                        ),
                                        // const SizedBox(height: 12),
                                        // _footerLinkButton(
                                        //   'Privacy Policy',
                                        //   () => Navigator.pushNamed(context, '/policy/privacy'),
                                        // ),
                                        // const SizedBox(width: 24),
                                        // _footerLinkButton(
                                        //   'Terms of Services',
                                        //   () => Navigator.pushNamed(context, '/policy/terms'),
                                        // ),
                                      ],
                                    )
                                  : Row(
                                      children: [
                                        const Text(
                                          '© 2025 Luverly. All rights reserved. Keep it classy (or don’t).',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 13,
                                            fontFamily: 'Roboto-Regular',
                                            fontWeight: FontWeight.w400,
                                            height: 1.5,
                                          ),
                                        ),
                                        // const SizedBox(width: 24),
                                        // _footerLinkButton(
                                        //   'Privacy Policy',
                                        //   () => Navigator.pushNamed(context, '/policy/privacy'),
                                        // ),
                                        // const SizedBox(width: 24),
                                        // _footerLinkButton(
                                        //   'Terms of Services',
                                        //   () => Navigator.pushNamed(context, '/policy/terms'),
                                        // ),
                                      ],
                                    ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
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
      controller: _emailController,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 17,
        fontFamily: 'AnnieUseYourTelescope-Regular',
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      cursorColor: Colors.black,
      decoration: const InputDecoration(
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

Future<bool> _submitEmail(BuildContext context) async {
  final email = _emailController.text.trim();

  debugPrint("Raw input: ${_emailController.text}");
  debugPrint("Trimmed email: $email");

  final bool isValid = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  ).hasMatch(email);
  debugPrint("Email validation result: $isValid");

  if (!isValid || email.length > 50) {
    debugPrint("Email is invalid or too long. Length: ${email.length}");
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
            child: const Text(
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

  try {
    await _dbRef.push().set({'email': email});
    _emailController.clear();
    debugPrint("Email successfully saved to database.");
    return true;
  } catch (e) {
    debugPrint("Error while saving email: $e");
    return false;
  }
}

Widget _surrenderButton(BuildContext context) {
  return LayoutBuilder(
    builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 1000;

      return Center(
        child: Padding(
          padding: EdgeInsets.only(top: isNarrow ? 24 : 0),
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: RawMaterialButton(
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

Widget _socialIconButton(String assetPath, String url) {
  return RawMaterialButton(
    onPressed: () async {
      final Uri uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        debugPrint('Could not launch $uri');
      }
    },
    constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
    padding: EdgeInsets.zero,
    shape: const CircleBorder(),
    child: Image.asset(assetPath, width: 24, height: 24, fit: BoxFit.contain),
  );
}
