import 'package:flutter/widgets.dart';

/// Padding wrappers for [Widget].
///
/// Every method wraps the receiver in a [Padding] widget — no restyling,
/// no new widget type. The chain is outside-in (like SwiftUI): the last
/// method is the outermost wrapper.
extension ErgoChainablePaddingX on Widget {
  /// Wraps the receiver in [Padding] with [EdgeInsets.all].
  ///
  /// ```dart
  /// const Text('Hi').ergoPad(16)
  /// // → Padding(padding: EdgeInsets.all(16), child: Text('Hi'))
  /// ```
  Widget ergoPad(double all) {
    return Padding(padding: EdgeInsets.all(all), child: this);
  }

  /// Wraps the receiver in [Padding] with [EdgeInsets.only].
  ///
  /// Each side defaults to `0`. Only pass the sides you need.
  ///
  /// ```dart
  /// const Text('Hi').ergoPadOnly(left: 16, top: 8)
  /// // → Padding(padding: EdgeInsets.only(left: 16, top: 8), child: Text('Hi'))
  /// ```
  Widget ergoPadOnly({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        left: left,
        top: top,
        right: right,
        bottom: bottom,
      ),
      child: this,
    );
  }

  /// Wraps the receiver in [Padding] with an arbitrary [EdgeInsetsGeometry].
  ///
  /// Use this when you need [EdgeInsetsDirectional] or a computed
  /// [EdgeInsets].
  ///
  /// ```dart
  /// const Text('Hi').ergoPadEdge(const EdgeInsets.fromLTRB(8, 16, 8, 16))
  /// ```
  Widget ergoPadEdge(EdgeInsetsGeometry padding) {
    return Padding(padding: padding, child: this);
  }
}
