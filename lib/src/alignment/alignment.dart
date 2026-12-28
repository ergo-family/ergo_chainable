import 'package:flutter/widgets.dart';

/// Alignment wrappers for [Widget].
extension ErgoChainableAlignmentX on Widget {
  /// Wraps the receiver in a [Center] widget.
  ///
  /// ```dart
  /// const Text('Hi').ergoCenter()
  /// // → Center(child: Text('Hi'))
  /// ```
  Widget ergoCenter() {
    return Center(child: this);
  }

  /// Wraps the receiver in an [Align] widget.
  ///
  /// ```dart
  /// const Text('Hi').ergoAlign(Alignment.topLeft)
  /// // → Align(alignment: Alignment.topLeft, child: Text('Hi'))
  /// ```
  ///
  /// Accepts any [AlignmentGeometry] — including [AlignmentDirectional].
  Widget ergoAlign(AlignmentGeometry alignment) {
    return Align(alignment: alignment, child: this);
  }
}
