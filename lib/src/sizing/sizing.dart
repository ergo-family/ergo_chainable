import 'package:flutter/widgets.dart';

/// Sizing wrappers for [Widget].
///
/// Every method wraps the receiver in a [SizedBox] or [Expanded] widget.
/// No restyling — the receiver is always preserved as the child.
extension ErgoChainableSizingX on Widget {
  /// Wraps the receiver in a [SizedBox] with optional [width] and [height].
  ///
  /// ```dart
  /// const Text('Hi').ergoSized(width: 200, height: 50)
  /// // → SizedBox(width: 200, height: 50, child: Text('Hi'))
  /// ```
  ///
  /// Note: [SizedBox] constrains the layout box. It does not clip the
  /// child's painting. To clip, chain `.ergoClipRRect()` or `.ergoClipOval()`.
  Widget ergoSized({double? width, double? height}) {
    return SizedBox(width: width, height: height, child: this);
  }

  /// Wraps the receiver in a [SizedBox] with a fixed [width].
  ///
  /// ```dart
  /// const Text('Hi').ergoWidth(200)
  /// // → SizedBox(width: 200, child: Text('Hi'))
  /// ```
  Widget ergoWidth(double width) {
    return SizedBox(width: width, child: this);
  }

  /// Wraps the receiver in a [SizedBox] with a fixed [height].
  ///
  /// ```dart
  /// const Text('Hi').ergoHeight(50)
  /// // → SizedBox(height: 50, child: Text('Hi'))
  /// ```
  Widget ergoHeight(double height) {
    return SizedBox(height: height, child: this);
  }

  /// Wraps the receiver in an [Expanded] widget.
  ///
  /// Must be used inside a [Row] or [Column]. Outside of one, Flutter
  /// throws an assertion at runtime.
  ///
  /// ```dart
  /// Row(children: [
  ///   const Text('Sidebar').ergoWidth(100),
  ///   const Text('Content').ergoExpanded(),
  /// ])
  /// ```
  Widget ergoExpanded({int flex = 1}) {
    return Expanded(flex: flex, child: this);
  }
}
