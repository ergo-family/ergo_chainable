import 'package:ergo_chainable/src/interaction/tappable.dart';
import 'package:flutter/widgets.dart';

/// Visual feedback modes for [ergoTap].
///
/// Controls what happens visually when the user presses the widget.
/// The default is [none] — no surprise animations.
enum ErgoTapFeedback {
  /// No visual feedback. The tap fires, the widget doesn't change.
  ///
  /// Use this when the wrapped widget already has its own press state
  /// (e.g., a Material button, a custom widget with its own animation).
  none,

  /// Scale down on press (1.0 → 0.96).
  ///
  /// Works well for buttons, icons, and cards.
  scale,

  /// Opacity dim on press (1.0 → 0.7).
  ///
  /// Works well for photos, list items, and tiles.
  opacity,

  /// Background color flash on press.
  ///
  /// Requires [ergoTap]'s `highlightColor` parameter to be set. If it's
  /// not set, the feedback silently becomes a no-op in release mode
  /// (and throws an assertion in debug mode).
  ///
  /// Works well for list items, chips, and menu rows.
  highlight,

  /// Scale + opacity combined (scale 0.96, opacity 0.85).
  ///
  /// Works well for premium buttons and hero cards.
  scaleAndOpacity,
}

/// Interaction wrappers for [Widget].
extension ErgoChainableInteractionX on Widget {
  /// Wraps the receiver in a [GestureDetector] with an optional tap handler.
  ///
  /// The tap handler is optional — passing `null` creates a gesture
  /// detector that does nothing on tap (useful for conditional wiring).
  ///
  /// The [feedback] parameter controls visual feedback. Defaults to
  /// [ErgoTapFeedback.none] — no visual change. Opt into feedback with
  /// [ErgoTapFeedback.scale], [opacity], [highlight], or [scaleAndOpacity].
  ///
  /// ```dart
  /// const Text('Tap me').ergoTap(() => print('tapped'));
  ///
  /// const Text('Press').ergoTap(
  ///   _onPress,
  ///   feedback: ErgoTapFeedback.scale,
  /// );
  ///
  /// const Text('Row').ergoTap(
  ///   _onRowTap,
  ///   feedback: ErgoTapFeedback.highlight,
  ///   highlightColor: const Color(0xFFE3F2FD),
  /// );
  /// ```
  ///
  /// When [feedback] is [ErgoTapFeedback.highlight] but [highlightColor]
  /// is `null`, an [AssertionError] is thrown in debug mode. In release
  /// mode, the highlight silently falls back to no visual feedback.
  Widget ergoTap(
    VoidCallback? onTap, {
    ErgoTapFeedback feedback = ErgoTapFeedback.none,
    Color? highlightColor,
    Duration feedbackDuration = const Duration(milliseconds: 150),
  }) {
    assert(
      feedback != ErgoTapFeedback.highlight || highlightColor != null,
      'feedback: ErgoTapFeedback.highlight requires a highlightColor.',
    );

    if (feedback == ErgoTapFeedback.none || onTap == null) {
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: this,
      );
    }

    return ErgoTappable(
      onTap: onTap,
      feedback: feedback,
      feedbackDuration: feedbackDuration,
      highlightColor: highlightColor,
      child: this,
    );
  }
}
