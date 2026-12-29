import 'package:flutter/widgets.dart';

/// Clipping wrappers for [Widget].
extension ErgoChainableClippingX on Widget {
  /// Wraps the receiver in a [ClipRRect] with a uniform rounded radius.
  ///
  /// ```dart
  /// const Image(image: AssetImage('a.png')).ergoClipRRect(12)
  /// // → ClipRRect(
  /// //     borderRadius: BorderRadius.circular(12),
  /// //     child: Image(...),
  /// //   )
  /// ```
  Widget ergoClipRRect(double radius) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: this,
    );
  }

  /// Wraps the receiver in a [ClipOval].
  ///
  /// ```dart
  /// const Image(image: AssetImage('a.png')).ergoClipOval()
  /// // → ClipOval(child: Image(...))
  /// ```
  Widget ergoClipOval() {
    return ClipOval(child: this);
  }
}
