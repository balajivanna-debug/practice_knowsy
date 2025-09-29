import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class BuyGameWebView extends StatefulWidget {
  final String url;
  const BuyGameWebView({super.key, required this.url});
  @override
  State<BuyGameWebView> createState() => _BuyGameWebViewState();
}

class _BuyGameWebViewState extends State<BuyGameWebView> {

  late final WebViewController _controller;
  bool isLoading = true;
 
  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted:  (_) => setState(() => isLoading = true),
          onPageFinished: (_) => setState(() => isLoading = false),
          onWebResourceError: (error) {
            debugPrint("WebView Error: ${error.description}");
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
   }

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.black),
        onPressed: () => Navigator.pop(context),
      ),
      title: const Text(
        "",
        style: TextStyle(
          color: Colors.black,
          fontFamily: 'Slackey-Regular', // ✅ Use Slackey font here
          fontWeight: FontWeight.w400,   // Match your button's weight
          fontSize: 22,                  // Keep a slightly bigger font for visibility
          height: 1.5,                   // Same height ratio as your button text
        ),
      ),
      centerTitle: true, // ✅ Centers the title for a cleaner look
    ),
    body: Stack(
      children: [
        WebViewWidget(controller: _controller),
        if (isLoading)
          const Center(
            child: CircularProgressIndicator(color: Colors.amber),
          ),
      ],
    ),
  );
 }
}
