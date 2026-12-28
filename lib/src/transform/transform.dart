import 'package:flutter/widgets.dart';

/// Transform wrappers for [Widget].
extension ErgoChainableTransformX on Widget {
  /// Wraps the receiver in a [Transform.rotate].
  ///
  /// `angle` is in radians (Flutter's convention). For 90 degrees use
  /// `math.pi / 2` ≈ `1.5708`.
  ///
  /// ```dart
  /// const Text('Hi').ergoRotate(0.5)
  /// // → Transform.rotate(angle: 0.5, child: Text('Hi'))
  /// ```
  Widget ergoRotate(double angle, {Alignment? alignment}) {
    return Transform.rotate(
      angle: angle,
      alignment: alignment,
      child: this,
    );
  }
}
