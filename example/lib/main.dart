import 'package:ergo_chainable/ergo_chainable.dart';
import 'package:flutter/widgets.dart';

void main() {
  runApp(const ErgoChainableExampleApp());
}

/// The root widget of the example app.
///
/// Uses [WidgetsApp] (not MaterialApp) to prove `ergo_chainable` is
/// UI-kit agnostic.
class ErgoChainableExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ErgoChainableExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFFFAFAFA),
      home: const ExamplePage(),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (routeContext, _, __) => builder(routeContext),
      ),
    );
  }
}

/// The main demo page.
class ExamplePage extends StatelessWidget {
  /// Creates the example page.
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        color: const Color(0xFFFAFAFA),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                const Text(
                  'ergo_chainable',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF111111),
                  ),
                ),
                4.vGapErgo,
                const Text(
                  'Fluent widget wrappers. Zero Material. Zero Cupertino.',
                  style: TextStyle(fontSize: 12, color: Color(0xFF666666)),
                ),
                32.vGapErgo,

                // ---- Padding ----
                const _SectionTitle('Padding'),
                const Text('Hi')
                    .ergoPad(16)
                    .ergoBackground(const Color(0xFF2196F3))
                    .ergoClipRRect(8)
                    .ergoPad(8),
                8.vGapErgo,
                const Text('Only').ergoPadOnly(left: 16, top: 4),
                8.vGapErgo,
                const Text('Edge')
                    .ergoPadEdge(const EdgeInsets.fromLTRB(8, 16, 8, 16)),
                24.vGapErgo,

                // ---- Sizing ----
                const _SectionTitle('Sizing'),
                const Text('Fixed 200×40')
                    .ergoCenter()
                    .ergoSized(width: 200, height: 40)
                    .ergoBackground(const Color(0xFFE3F2FD)),
                8.vGapErgo,
                Row(
                  children: [
                    const Text('Sidebar')
                        .ergoWidth(80)
                        .ergoPad(8)
                        .ergoBackground(const Color(0xFFFFF3E0)),
                    const Text('Content')
                        .ergoExpanded()
                        .ergoPad(8)
                        .ergoBackground(const Color(0xFFE8F5E9)),
                  ],
                ),
                24.vGapErgo,

                // ---- Alignment ----
                const _SectionTitle('Alignment'),
                const Text('Centered')
                    .ergoCenter()
                    .ergoSized(width: 200, height: 40)
                    .ergoBackground(const Color(0xFFF3E5F5)),
                8.vGapErgo,
                const Text('Top-left')
                    .ergoAlign(Alignment.topLeft)
                    .ergoSized(width: 200, height: 40)
                    .ergoBackground(const Color(0xFFE0F2F1)),
                24.vGapErgo,

                // ---- Clipping ----
                const _SectionTitle('Clipping'),
                const Text('Rounded')
                    .ergoPad(16)
                    .ergoBackground(const Color(0xFF2196F3))
                    .ergoClipRRect(12),
                8.vGapErgo,
                const Text('Oval')
                    .ergoPad(16)
                    .ergoBackground(const Color(0xFF4CAF50))
                    .ergoClipOval(),
                24.vGapErgo,

                // ---- Background ----
                const _SectionTitle('Background'),
                const Text('Colored background')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFFFF9800)),
                24.vGapErgo,

                // ---- Interaction ----
                const _SectionTitle('Interaction'),
                const Text('Tap me (no feedback)')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF9E9E9E))
                    .ergoTap(_onTap),
                8.vGapErgo,
                const Text('Tap me (scale)')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF2196F3))
                    .ergoTap(_onTap, feedback: ErgoTapFeedback.scale),
                8.vGapErgo,
                const Text('Tap me (opacity)')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF4CAF50))
                    .ergoTap(_onTap, feedback: ErgoTapFeedback.opacity),
                8.vGapErgo,
                const Text('Tap me (highlight)').ergoPad(12).ergoTap(
                      _onTap,
                      feedback: ErgoTapFeedback.highlight,
                      highlightColor: const Color(0xFFE3F2FD),
                    ),
                8.vGapErgo,
                const Text('Tap me (scaleAndOpacity)')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF673AB7))
                    .ergoTap(
                      _onTap,
                      feedback: ErgoTapFeedback.scaleAndOpacity,
                    ),
                24.vGapErgo,

                // ---- Visibility ----
                const _SectionTitle('Visibility'),
                const Text('Opacity 0.5')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF2196F3))
                    .ergoOpacity(0.5),
                8.vGapErgo,
                const Text('Opacity 0.2')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFF2196F3))
                    .ergoOpacity(0.2),
                24.vGapErgo,

                // ---- Transform ----
                const _SectionTitle('Transform'),
                const Text('Rotated')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFFE91E63))
                    .ergoClipRRect(8)
                    .ergoRotate(0.15),
                24.vGapErgo,

                // ---- Safe Area ----
                const _SectionTitle('Safe Area'),
                const Text('Safe area wrapper')
                    .ergoPad(12)
                    .ergoBackground(const Color(0xFFE0F7FA))
                    .ergoSafeArea(bottom: false),
                24.vGapErgo,

                // ---- Box ----
                const _SectionTitle('Box'),
                const Text('Decorated box').ergoBox(
                  padding: const EdgeInsets.all(16),
                  color: const Color(0xFFFFFFFF),
                  radius: 12,
                  border: const Border.fromBorderSide(
                    BorderSide(color: Color(0xFFE0E0E0)),
                  ),
                  boxShadow: [
                    const BoxShadow(
                      color: Color(0x1A000000),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                8.vGapErgo,
                const Text('Gradient box').ergoPad(12).ergoBox(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2196F3), Color(0xFF9C27B0)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      radius: 16,
                      clip: true,
                    ),
                48.vGapErgo,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onTap() {
    // In a real app, this would trigger state changes, navigation, etc.
    debugPrint('Tapped!');
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: Color(0xFF999999),
        ),
      ),
    );
  }
}

/// Vertical gap helper (from ergo_utils — or manual SizedBox for this example).
extension _Gap on num {
  Widget get vGapErgo => SizedBox(height: toDouble());
}
