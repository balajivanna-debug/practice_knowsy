
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui' as ui; // Alias for dart:ui to avoid conflict with ui.Image
import 'package:firebase_database/firebase_database.dart';
// import 'package:go_router/go_router.dart';

// --- STROKETEXT WIDGET DEFINITION ---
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

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});
  
  // --- Font and Size Configuration (Centralized) ---
  static const String headingFontFamily = 'Slackey-Regular';
  static const String bodyFontFamily    = 'AnnieUseYourTelescope-Regular';
  
  static  double h1FontSize = 28.0;
  static  double h2FontSize = 24.0;
  static const double h3FontSize       = 20.0;
  static  double bodyFontSize     =  16.0 ;
  static  double listItemFontSize = 16.0;
  // --- End Font and Size Configuration ---
  
  @override
  Widget build(BuildContext context) {
    // Determine responsive parameters once at the top of the build method
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 537;
    final bool isNarrow = screenWidth < 1000;

        bodyFontSize = isMobile ? 16.0 : 20;
   double h1FontSize = isMobile ? 20:28.0;
   double h2FontSize = isMobile ? 20:24.0;
double listItemFontSize = isMobile ? 16.0:20;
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
    
    StrokeText heading3(String text) => StrokeText(
          text: text,
          fontSize: h3FontSize,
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

    final TextStyle bodyItalicTextStyle = TextStyle(
      fontSize: bodyFontSize,
      fontFamily: bodyFontFamily,
      color: Colors.black,
      height: 1.4,
      // fontStyle: FontStyle.italic,
    );

    final TextStyle regularListItemTextStyle = TextStyle(
      fontSize: listItemFontSize,
      fontFamily: bodyFontFamily,
      color: Colors.black,
      height: 1.4,
    );

    final TextStyle boldRegularTextStyle = TextStyle(
      fontSize: bodyFontSize,
      fontWeight: FontWeight.bold,
      fontFamily: bodyFontFamily,
      color: Colors.black,
      height: 1.4
    );

    // --- Helper method for building list items (NOW A LOCAL FUNCTION IN build) ---
    Widget _buildListItem(
        BuildContext context,
        String? boldText,
        String? regularText,
        TextStyle regularStyle,
        TextStyle boldStyle,
        ) {
      return Padding(
        padding: const EdgeInsets.only(left: 16.0, bottom: 4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('• ', style: regularStyle),
            Expanded(
              child: RichText(
                text: TextSpan(
                  children: [
                    if (boldText != null)
                      TextSpan(
                        text: '$boldText ',
                        style: boldStyle,
                      ),
                    if (regularText != null)
                      TextSpan(
                        text: regularText,
                        style: regularStyle,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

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
              final bool isMobileAppBar = constraints.maxWidth < 537; // Scoped for app bar's specific constraints
              return Row(
                mainAxisAlignment:
                    isMobileAppBar ? MainAxisAlignment.center : MainAxisAlignment.start,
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
                          image: AssetImage('assets/mainDart_File/knowsyLogo.png'),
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
                  //   child: Text( // Standard Text widget for navigation title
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
            // --- Privacy Policy Content Area (Selective StrokeText and standard Text) ---
            Padding(
              padding:  EdgeInsets.all( isMobile ? 35:60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // const SizedBox(height: 20),
                  // heading1('Privacy Policy for Knowsy'), // StrokeText
                  // const SizedBox(height: 8),
                 Center( 
    child: heading1('Privacy Policy'),
  ),
 // StrokeText
                  const SizedBox(height: 78),
                  Text('Last updated: July 22, 2025', style: bodyItalicTextStyle), // Standard Text
                  const SizedBox(height: 16),
                  Text('This Privacy Policy describes Our policies and procedures on the collection, use and disclosure of Your information when You use the Service and tells You about Your privacy rights and how the law protects You.', style: regularBodyTextStyle), // Standard Text
                  Text('We use Your Personal data to provide and improve the Service.', style: regularBodyTextStyle), // Standard Text
                  RichText( // Standard RichText
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'By using the Service, You agree to the collection and use of information in accordance with this Privacy Policy. This Privacy Policy has been created with the help of the ',
                          style: regularBodyTextStyle,
                        ),
                        TextSpan(
                          text: 'Privacy Policy Generator',
                          style: regularBodyTextStyle.copyWith(color: Colors.black, decoration: TextDecoration.none),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final Uri url = Uri.parse('');
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url);
                              } else {
                                debugPrint('Could not launch $url');
                              }
                            },
                        ),
                        TextSpan(
                          text: '.',
                          style: regularBodyTextStyle,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  heading2('Interpretation and Definitions'), // StrokeText
                  const SizedBox(height: 48),
                  heading3('Interpretation'), // StrokeText
                  const SizedBox(height: 8),
                  Text('The words of which the initial letter is capitalized have meanings defined under the following conditions. The following definitions shall have the same meaning regardless of whether they appear in singular or in plural.', style: regularBodyTextStyle), // Standard Text
                  const SizedBox(height: 30),
                  heading3('Definitions'), // StrokeText
                  const SizedBox(height: 30),
                  Text('For the purposes of this Privacy Policy:', style: regularBodyTextStyle), // Standard Text
                  _buildListItem(
                    context,
                    'Account',
                    'means a unique account created for You to access our Service or parts of our Service.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Affiliate',
                    'means an entity that controls, is controlled by or is under common control with a party, where "control" means ownership of 50% or more of the shares, equity interest or other securities entitled to vote for election of directors or other managing authority.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Company',
                    '(referred to as either "the Company", "We", "Us" or "Our" in this Agreement) refers to Luverly , Sunnyvale, CA 94087.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Cookies',
                    'are small files that are placed on Your computer, mobile device or any other device by a website, containing the details of Your Browse history on that website among its many uses.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Country',
                    'refers to: California, United States',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Device',
                    'means any device that can access the Service such as a computer, a cellphone or a digital tablet.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Personal Data',
                    'is any information that relates to an identified or identifiable individual.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Service',
                    'refers to the Website.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Service Provider',
                    'means any natural or legal person who processes the data on behalf of the Company. It refers to third-party companies or individuals employed by the Company to facilitate the Service, to provide the Service on behalf of the Company, to perform services related to the Service or to assist the Company in analyzing how the Service is used.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Usage Data',
                    'refers to data collected automatically, either generated by the use of the Service or from the Service infrastructure itself (for example, the duration of a page visit).',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Website',
                    'refers to Knowsy, accessible from knowsy.game',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'You',
                    'means the individual accessing or using the Service, or the company, or other legal entity on behalf of which such individual is accessing or using the Service, as applicable.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  const SizedBox(height: 26),
                  heading2('Collecting and Using Your Personal Data'), // StrokeText
                  const SizedBox(height: 48),
                  heading3('Types of Data Collected'), // StrokeText
                  const SizedBox(height: 30),
                  heading3('Personal Data'), // StrokeText
                  const SizedBox(height: 30),
                  Text('While using Our Service, We may ask You to provide Us with certain personally identifiable information that can be used to contact or identify You. Personally identifiable information may include, but is not limited to:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    null,
                    'Email address',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'First name and last name',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'Usage Data',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  const SizedBox(height: 28),
                  heading3('Usage Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('Usage Data is collected automatically when using the Service.', style: regularBodyTextStyle),
                  Text('Usage Data may include information such as Your Device\'s Internet Protocol address (e.g. IP address), browser type, browser version, the pages of our Service that You visit, the time and date of Your visit, the time spent on those pages, unique device identifiers and other diagnostic data.', style: regularBodyTextStyle),
                  Text('When You access the Service by or through a mobile device, We may collect certain information automatically, including, but not limited to, the type of mobile device You use, Your mobile device unique ID, the IP address of Your mobile device, Your mobile operating system, the type of mobile Internet browser You use, unique device identifiers and other diagnostic data.', style: regularBodyTextStyle),
                  Text('We may also collect information that Your browser sends whenever You visit our Service or when You access the Service by or through a mobile device.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Tracking Technologies and Cookies'), // StrokeText
                  const SizedBox(height: 28),
                  Text('We use Cookies and similar tracking technologies to track the activity on Our Service and store certain information.', style: regularBodyTextStyle),
                  Text('Tracking technologies used are beacons, tags, and scripts to collect and track information and to improve and analyze Our Service. The technologies We use may include:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    'Cookies or Browser Cookies.',
                    'A cookie is a small file placed on Your Device. You can instruct Your browser to refuse all Cookies or to indicate when a Cookie is being sent. However, if You do not accept Cookies, You may not be able to use some parts of our Service. Unless you have adjusted Your browser setting so that it will refuse Cookies, our Service may use Cookies.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'Web Beacons.',
                    'Certain sections of our Service and our emails may contain small electronic files known as web beacons (also referred to as clear gifs, pixel tags, and single-pixel gifs) that permit the Company, for example, to count users who have visited those pages or opened an email and for other related website statistics (for example, recording the popularity of a certain section and verifying system and server integrity).',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  Text('Cookies can be "Persistent" or "Session" Cookies. Persistent Cookies remain on Your personal computer or mobile device when You go offline, while Session Cookies are deleted as soon as You close Your web browser.', style: regularBodyTextStyle),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'You can learn more about cookies on ',
                          style: regularBodyTextStyle,
                        ),
                        TextSpan(
                          text: 'TermsFeed website',
                          style: regularBodyTextStyle.copyWith(color: Colors.black, decoration: TextDecoration.underline),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final Uri url = Uri.parse('https://www.termsfeed.com/blog/cookies/#What_Are_Cookies');
                              if (await canLaunchUrl(url)) {
                                await launchUrl(url);
                              } else {
                                debugPrint('Could not launch $url');
                              }
                            },
                        ),
                        TextSpan(
                          text: ' article.',
                          style: regularBodyTextStyle,
                        ),
                      ],
                    ),
                  ),
                  Text('We use both Session and Persistent Cookies for the purposes set out below:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    'Necessary / Essential Cookies',
                    null,
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Type: Session Cookies', style: regularListItemTextStyle),
                        Text('Administered by: Us', style: regularListItemTextStyle),
                        Text('Purpose: These Cookies are essential to provide You with services available through the Website and to enable You to use some of its features. They help to authenticate users and prevent fraudulent use of user accounts. Without these Cookies, the services that You have asked for cannot be provided, and We only use these Cookies to provide You with those services.', style: regularListItemTextStyle),
                      ],
                    ),
                  ),
                  _buildListItem(
                    context,
                    'Cookies Policy / Notice Acceptance Cookies',
                    null,
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Type: Persistent Cookies', style: regularListItemTextStyle),
                        Text('Administered by: Us', style: regularListItemTextStyle),
                        Text('Purpose: These Cookies identify if users have accepted the use of cookies on the Website.', style: regularListItemTextStyle),
                      ],
                    ),
                  ),
                  _buildListItem(
                    context,
                    'Functionality Cookies',
                    null,
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Type: Persistent Cookies', style: regularListItemTextStyle),
                        Text('Administered by: Us', style: regularListItemTextStyle),
                        Text('Purpose: These Cookies allow us to remember choices You make when You use the Website, such as remembering your login details or language preference. The purpose of these Cookies is to provide You with a more personal experience and to avoid You having to re-enter your preferences every time You use the Website.', style: regularListItemTextStyle),
                      ],
                    ),
                  ),
                  Text('For more information about the cookies we use and your choices regarding cookies, please visit our Cookies Policy or the Cookies section of our Privacy Policy.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Use of Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('The Company may use Personal Data for the following purposes:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    'To provide and maintain our Service',
                    ', including to monitor the usage of our Service.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'To manage Your Account:',
                    'to manage Your registration as a user of the Service. The Personal Data You provide can give You access to different functionalities of the Service that are available to You as a registered user.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'For the performance of a contract:',
                    'the development, compliance and undertaking of the purchase contract for the products, items or services You have purchased or of any other contract with Us through the Service.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'To contact You:',
                    'To contact You by email, telephone calls, SMS, or other equivalent forms of electronic communication, such as a mobile application\'s push notifications regarding updates or informative communications related to the functionalities, products or contracted services, including the security updates, when necessary or reasonable for their implementation.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'To provide You',
                    'with news, special offers and general information about other goods, services and events which we offer that are similar to those that you have already purchased or enquired about unless You have opted not to receive such information.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'To manage Your requests:',
                    'To attend and manage Your requests to Us.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'For business transfers:',
                    'We may use Your information to evaluate or conduct a merger, divestiture, restructuring, reorganization, dissolution, or other sale or transfer of some or all of Our assets, whether as a going concern or as part of bankruptcy, liquidation, or similar proceeding, in which Personal Data held by Us about our Service users is among the assets transferred.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'For other purposes:',
                    'We may use Your information for other purposes, such as data analysis, identifying usage trends, determining the effectiveness of our promotional campaigns and to evaluate and improve our Service, products, services, marketing and your experience.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  Text('We may share Your personal information in the following situations:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    'With Service Providers:',
                    'We may share Your personal information with Service Providers to monitor and analyze the use of our Service, to contact You.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'For business transfers:',
                    'We may share or transfer Your personal information in connection with, or during negotiations of, any merger, sale of Company assets, financing, or acquisition of all or a portion of Our business to another company.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'With Affiliates:',
                    'We may share Your information with Our affiliates, in which case we will require those affiliates to honor this Privacy Policy. Affiliates include Our parent company and any other subsidiaries, joint venture partners or other companies that We control or that are under common control with Us.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'With business partners:',
                    'We may share Your information with Our business partners to offer You certain products, services or promotions.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'With other users:',
                    'when You share personal information or otherwise interact in the public areas with other users, such information may be viewed by all users and may be publicly distributed outside.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    'With Your consent:',
                    'We may disclose Your personal information for any other purpose with Your consent.',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  const SizedBox(height: 28),
                  heading3('Retention of Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('The Company will retain Your Personal Data only for as long as is necessary for the purposes set out in this Privacy Policy.', style: regularBodyTextStyle),
                  Text('We will retain and use Your Personal Data to the extent necessary to comply with our legal obligations (for example, if we are required to retain your data to comply with applicable laws), resolve disputes, and enforce our legal agreements and policies.', style: regularBodyTextStyle),
                  Text('The Company will also retain Usage Data for internal analysis purposes. Usage Data is generally retained for a shorter period of time, except when this data is used to strengthen the security or to improve the functionality of Our Service, or We are legally obligated to retain this data for longer time periods.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Transfer of Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('Your information, including Personal Data, is processed at the Company\'s operating offices and in any other places where the parties involved in the processing are located. It means that this information may be transferred to — and maintained on — computers located outside of Your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from Your jurisdiction.', style: regularBodyTextStyle),
                  Text('Your consent to this Privacy Policy followed by Your submission of such information represents Your agreement to that transfer.', style: regularBodyTextStyle),
                  Text('The Company will take all steps reasonably necessary to ensure that Your data is treated securely and in accordance with this Privacy Policy and no transfer of Your Personal Data will take place to an organization or a country unless there are adequate controls in place including the security of Your data and other personal information.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Delete Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('You have the right to delete or request that We assist in deleting the Personal Data that We have collected about You.', style: regularBodyTextStyle),
                  Text('Our Service may give You the ability to delete certain information about You from within the Service.', style: regularBodyTextStyle),
                  Text('You may update, amend, or delete Your information at any time by signing in to Your Account, if you have one, and visiting the account settings section that allows you to manage Your personal information.', style: regularBodyTextStyle),
                  Text('You may also contact Us to request access to, correct, or delete any personal information that You have provided to Us.', style: regularBodyTextStyle),
                  Text('Please note, however, that We may need to retain certain information when we have a legal obligation or lawful basis to do so.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Disclosure of Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  heading3('Business Transactions'), // StrokeText
                  const SizedBox(height: 28),
                  Text('If the Company is involved in a merger, acquisition or asset sale, Your Personal Data may be transferred. We will provide notice before Your Personal Data is transferred and becomes subject to a different Privacy Policy.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Law enforcement'), // StrokeText
                  const SizedBox(height: 28),
                  Text('Under certain circumstances, the Company may be required to disclose Your Personal Data if required to do so by law or in response to valid requests by public authorities (e.g. a court or a government agency).', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading3('Other legal requirements'), // StrokeText
                  const SizedBox(height: 28),
                  Text('The Company may disclose Your Personal Data in the good faith belief that such action is necessary to:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    null,
                    'Comply with a legal obligation',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'Protect and defend the rights or property of the Company',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'Prevent or investigate possible wrongdoing in connection with the Service',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'Protect the personal safety of Users of the Service or the public',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  _buildListItem(
                    context,
                    null,
                    'Protect against legal liability',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  const SizedBox(height: 28),
                  heading3('Security of Your Personal Data'), // StrokeText
                  const SizedBox(height: 28),
                  Text('The security of Your Personal Data is important to Us, but remember that no method of transmission over the Internet, or method of electronic storage is 100% secure. While We strive to use commercially acceptable means to protect Your Personal Data, We cannot guarantee its absolute security.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading2('Children\'s Privacy'), // StrokeText
                  const SizedBox(height: 28),
                  Text('Our Service does not address anyone under the age of 13. We do not knowingly collect personally identifiable information from anyone under the age of 13. If You are a parent or guardian and You are aware that Your child has provided Us with Personal Data, please contact Us. If We become aware that We have collected Personal Data from anyone under the age of 13 without verification of parental consent, We take steps to remove that information from Our servers.', style: regularBodyTextStyle),
                  Text('If We need to rely on consent as a legal basis for processing Your information and Your country requires consent from a parent, We may require Your parent\'s consent before We collect and use that information.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading2('Links to Other Websites'), // StrokeText
                  const SizedBox(height: 28),
                  Text('Our Service may contain links to other websites that are not operated by Us. If You click on a third party link, You will be directed to that third party\'s site. We strongly advise You to review the Privacy Policy of every site You visit.', style: regularBodyTextStyle),
                  Text('We have no control over and assume no responsibility for the content, privacy policies or practices of any third party sites or services.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading2('Changes to this Privacy Policy'), // StrokeText
                  const SizedBox(height: 28),
                  Text('We may update Our Privacy Policy from time to time. We will notify You of any changes by posting the new Privacy Policy on this page.', style: regularBodyTextStyle),
                  Text('We will let You know via email and/or a prominent notice on Our Service, prior to the change becoming effective and update the "Last updated" date at the top of this Privacy Policy.', style: regularBodyTextStyle),
                  Text('You are advised to review this Privacy Policy periodically for any changes. Changes to this Privacy Policy are effective when they are posted on this page.', style: regularBodyTextStyle),
                  const SizedBox(height: 28),
                  heading2('Contact Us'), // StrokeText
                  const SizedBox(height: 28),
                  Text('If you have any questions about this Privacy Policy, You can contact us:', style: regularBodyTextStyle),
                  _buildListItem(
                    context,
                    null,
                    'By email: knowsy.game@luverly.shop',
                    regularListItemTextStyle,
                    boldRegularTextStyle,
                  ),
                  const SizedBox(height: 16),
                  // Text('Generated using TermsFeed Privacy Policy Generator', style: bodyItalicTextStyle),
                ],
              ),
            ),

            // --- End Privacy Policy Content Area ---
            // --- Remaining sections from your original code (unchanged in content logic) ---
            // These sections now use the `isMobile` and `isNarrow` variables defined at the top of `build`.
            // Removed redundant inner LayoutBuilders to simplify structure,
            // as the top-level `isMobile` and `isNarrow` based on `MediaQuery` usually suffice for full-screen responsiveness.
            Container(
              width: double.infinity,
              height: isNarrow && isMobile // Using top-level `isNarrow` and `isMobile`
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
              child: Stack( // Replaced inner LayoutBuilder with direct Stack, using top-level isMobile/isNarrow
                children: [
                  Align(
                    alignment: Alignment.topCenter,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: isMobile ? 65 : 80,
                      ),
                      child: ConstrainedBox(
                        constraints:  BoxConstraints(
                          maxWidth: isMobile ? 285:868,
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
                 decoration: const BoxDecoration(
                 color: Colors.white,
                 ),
                 child: Stack( // Replaced inner LayoutBuilder with direct Stack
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
                      offset: Offset(
                        0,
                        isMobile ? 175 : 138,
                      ),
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
                      offset: Offset(
                        0,
                        isMobile ? 303 : 218,
                      ),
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
                              debugPrint(
                                'Could not launch $url',
                              );
                            }
                          },
                          constraints: BoxConstraints(
                            minWidth: isMobile ? 300 : 338,
                            minHeight: 53,
                          ),
                          padding: EdgeInsets.zero,
                          fillColor: const Color(0xFFFCC902),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(30),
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
                    alignment: isMobile ? Alignment.center : Alignment.bottomRight,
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
                    alignment: isMobile ? Alignment.center : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? -30 : -126,
                        isMobile ? 225 : 0,
                      ),
                      child: _imageBox(
                        "assets/mainDart_File/yellow avatars 3.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? 20 : -65,
                        isMobile ? 228.1 : 0,
                      ),
                      child: _imageBox(
                        "assets/mainDart_File/green avatars 2.png",
                        isMobile ? 80 : 105,
                        isMobile ? 80 : 105,
                      ),
                    ),
                  ),
                  Align(
                    alignment: isMobile ? Alignment.center : Alignment.bottomRight,
                    child: Transform.translate(
                      offset: Offset(
                        isMobile ? 65 : -10,
                        isMobile ? 224 : -0,
                      ),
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
   
// You must have the 'isMobile' variable defined in the scope where you place this code.
// For example: final bool isMobile = MediaQuery.of(context).size.width < 537;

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
          padding: EdgeInsets.only(
            top: isMobile ? 40 : 80,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1280,
            ),
            child: SizedBox(
              width: isMobile ? 300 : 970,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    isNarrow ? CrossAxisAlignment.center : CrossAxisAlignment.start,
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
                                        'assets/mainDart_File/knowsyLogo.png'),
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
                                        ..style = PaintingStyle.stroke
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                        'assets/mainDart_File/knowsyLogo.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      alignment: Alignment.centerLeft,
                                      children: [
                                        Text(
                                          'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                          textAlign: TextAlign.left,
                                          style: TextStyle(
                                            fontSize: isMobile ? 25 : 32,
                                            fontWeight: FontWeight.w500,
                                            fontFamily: 'Slackey-Regular',
                                            height: 1.5,
                                            foreground: Paint()
                                              ..style = PaintingStyle.stroke
                                              ..strokeWidth = 1
                                              ..color = Colors.black,
                                          ),
                                        ),
                                        Text(
                                          'Psst… We’re just getting started. Getting nosier by the minute (and loving it).',
                                          textAlign: TextAlign.left,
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
                                    const SizedBox(height: 16),
                                  ],
                                ),
                              ),
                            ],
                          ),
                  ),
                  RichText(
                    textAlign: isNarrow ? TextAlign.center : TextAlign.left,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'Got a fun question idea? We’re all ears (and giggles).\nSlide into our inbox: ',
                          style: TextStyle(
                            fontSize: isMobile ? 19.5 : 20,
                            fontFamily: 'AnnieUseYourTelescope-Regular',
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Colors.black,
                          ),
                        ),
                        TextSpan(
                          text: 'knowsy.game@luverly.shop',
                          style: TextStyle(
                            fontSize: isMobile ? 19.5 : 20,
                            fontFamily: 'AnnieUseYourTelescope-Regular',
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF13951C),
                            decoration: TextDecoration.underline,
                            decorationColor: const Color(0xFF13951C),
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              final Uri emailUri = Uri(
                                scheme: 'mailto',
                                path: 'knowsy.game@luverly.shop',
                                query: Uri.encodeFull('subject=I have an idea!'),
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
                        side: BorderSide(width: 1, color: Colors.black),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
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
      

// --- HELPER WIDGETS ---
// Place these functions outside your build method, but inside your file.


              ],
            // ),
          ),
         ),
       );
     }
   }

// Widget _socialIconButton(String assetPath, String url) {
//   return RawMaterialButton(
//     onPressed: () async {
//       final Uri uri = Uri.parse(url);
//       if (await canLaunchUrl(uri)) {
//         await launchUrl(uri, mode: LaunchMode.externalApplication);
//       } else {
//         debugPrint('Could not launch $uri');
//       }
//     },
//     constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
//     padding: EdgeInsets.zero,
//     shape: const CircleBorder(),
//     child: Image.asset(assetPath, width: 24, height: 24, fit: BoxFit.contain),
//   );
// }

Widget _footerLinkButton(String text, VoidCallback onPressed) {
  return TextButton(
    onPressed: onPressed,
    style: TextButton.styleFrom(
      padding: EdgeInsets.zero,
      minimumSize: Size.zero,
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    child: Text(
      text,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 13,
        fontFamily: 'Roboto-Regular',
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
    ),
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
 print("Email is invalid or too long. Length: ${email.length}");
  // final bool isValid = true;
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
          padding: EdgeInsets.only(
            top: isNarrow ? 24 : 0,
          ),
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


// Widget _footerLinkButton(String text, VoidCallback onTap) {
//   return MouseRegion(
//     cursor: SystemMouseCursors.click,
//     child: RawMaterialButton(
//       onPressed: onTap,
//       materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
//       padding: EdgeInsets.zero,
//       constraints: const BoxConstraints(),
//       child: Text(
//         text,
//         style: const TextStyle(
//           decoration: TextDecoration.underline,
//           color: Colors.black,
//           fontSize: 13,
//           fontFamily: 'Roboto-Regular',
//           fontWeight: FontWeight.w400,
//           height: 1.5,
//         ),
//       ),
//     ),
//   );
// }
