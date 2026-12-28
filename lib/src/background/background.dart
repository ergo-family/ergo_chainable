import 'package:flutter/widgets.dart';

/// Background wrappers for [Widget].
extension ErgoChainableBackgroundX on Widget {
  /// Wraps the receiver in a [ColoredBox] with a solid [color].
  ///
  /// Uses [ColoredBox] (not `Container`) because [ColoredBox] is the
  /// lightweight, UI-kit-agnostic primitive — no Material dependency.
  ///
  /// ```dart
  /// const Text('Hi').ergoBackground(const Color(0xFF2196F3))
  /// // → ColoredBox(color: Color(0xFF2196F3), child: Text('Hi'))
  /// ```
  Widget ergoBackground(Color color) {
    return ColoredBox(color: color, child: this);
  }
}
