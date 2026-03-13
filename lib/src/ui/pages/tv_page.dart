import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rodja/src/constants/app_env.dart';
import 'package:rodja/src/ui/widgets/tv_web_embed.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TvPage extends StatefulWidget {
  const TvPage({super.key});

  @override
  State<TvPage> createState() => _TvPageState();
}

class _TvPageState extends State<TvPage> {
  WebViewController? _controller;
  bool _isFullscreen = false;
  bool _isTvLoading = true;
  int _tvLoadProgress = 0;

  bool get _supportsEmbeddedWebView {
    if (kIsWeb) {
      return false;
    }

    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  @override
  void initState() {
    super.initState();

    if (_supportsEmbeddedWebView) {
      _controller = WebViewController()
        ..setNavigationDelegate(
          NavigationDelegate(
            onPageStarted: (_) {
              if (!mounted) {
                return;
              }
              setState(() {
                _isTvLoading = true;
                _tvLoadProgress = 0;
              });
            },
            onProgress: (progress) {
              if (!mounted) {
                return;
              }
              setState(() {
                _tvLoadProgress = progress;
              });
            },
            onPageFinished: (_) {
              if (!mounted) {
                return;
              }
              setState(() {
                _isTvLoading = false;
                _tvLoadProgress = 100;
              });
            },
            onWebResourceError: (_) {
              if (!mounted) {
                return;
              }
              setState(() {
                _isTvLoading = false;
              });
            },
          ),
        )
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse(rodjaTvLiveUrl));
    }
  }

  @override
  void dispose() {
    if (_isFullscreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.dispose();
  }

  void _enterFullscreen() {
    setState(() => _isFullscreen = true);
    if (!kIsWeb) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  void _exitFullscreen() {
    setState(() => _isFullscreen = false);
    if (!kIsWeb) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  Future<void> _openInBrowser() async {
    final uri = Uri.parse(rodjaTvLiveUrl);
    final launched = await launchUrl(
      uri,
      mode: kIsWeb
          ? LaunchMode.platformDefault
          : LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );

    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuka Rodja TV di browser.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final supportsNativeEmbedded =
        _supportsEmbeddedWebView && _controller != null;
    final playerBody = _buildPlayerBody(supportsNativeEmbedded, context);

    if (_isFullscreen) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _exitFullscreen();
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              playerBody,
              Positioned(
                top: 0,
                right: 0,
                child: SafeArea(
                  child: IconButton(
                    onPressed: _exitFullscreen,
                    tooltip: 'Keluar fullscreen',
                    icon: const Icon(
                      Icons.fullscreen_exit,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rodja TV'),
        actions: [
          if (supportsNativeEmbedded)
            IconButton(
              onPressed: _enterFullscreen,
              tooltip: 'Fullscreen',
              icon: const Icon(Icons.fullscreen),
            ),
          IconButton(
            onPressed: _openInBrowser,
            tooltip: 'Buka di browser',
            icon: const Icon(Icons.open_in_new),
          ),
        ],
      ),
      body: playerBody,
    );
  }

  Widget _buildPlayerBody(bool supportsNativeEmbedded, BuildContext context) {
    if (supportsNativeEmbedded) {
      return Stack(
        fit: StackFit.expand,
        children: [
          WebViewWidget(controller: _controller!),
          if (_isTvLoading)
            Container(
              color: Colors.black.withValues(alpha: 0.12),
              alignment: Alignment.center,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _tvLoadProgress > 0 && _tvLoadProgress < 100
                          ? 'Connecting... ${_tvLoadProgress.toString()}%'
                          : 'Connecting live stream...',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
        ],
      );
    }
    if (kIsWeb) {
      return Column(
        children: [
          Container(
            width: double.infinity,
            color: Colors.amber.shade100,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: const Text(
              'Jika video tidak tampil, kemungkinan dibatasi oleh browser/server. Gunakan tombol di kanan atas untuk membuka tab baru.',
            ),
          ),
          Expanded(child: buildTvWebEmbed(url: rodjaTvLiveUrl)),
        ],
      );
    }
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.tv_outlined, size: 56),
            const SizedBox(height: 12),
            Text(
              'Mode embed belum tersedia di platform ini.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Silakan buka Rodja TV langsung di browser.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _openInBrowser,
              icon: const Icon(Icons.open_in_new),
              label: const Text('Buka Rodja TV'),
            ),
          ],
        ),
      ),
    );
  }
}
