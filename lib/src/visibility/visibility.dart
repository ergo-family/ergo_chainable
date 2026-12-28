import 'package:flutter/widgets.dart';

/// Visibility wrappers for [Widget].
extension ErgoChainableVisibilityX on Widget {
  /// Wraps the receiver in an [Opacity] widget.
  ///
  /// `opacity` is `0.0` (fully transparent) to `1.0` (fully opaque).
  ///
  /// ```dart
  /// const Text('Hi').ergoOpacity(0.9)
  /// // → Opacity(opacity: 0.9, child: Text('Hi'))
  /// ```
  ///
  /// Note: [Opacity] is expensive for animations. For animated opacity
  /// changes, use Flutter's [AnimatedOpacity] or `ergo_motion`'s
  /// `.ergoFade()` (when it ships).
  Widget ergoOpacity(double opacity) {
    return Opacity(opacity: opacity, child: this);
  }
}
