import 'package:flutter/widgets.dart';

/// Safe area wrappers for [Widget].
extension ErgoChainableSafeAreaX on Widget {
  /// Wraps the receiver in a [SafeArea].
  ///
  /// Each edge defaults to `true`. Pass `false` for any edge to opt out.
  ///
  /// ```dart
  /// const MyPage().ergoSafeArea()
  /// // → SafeArea(child: MyPage())
  ///
  /// const MyPage().ergoSafeArea(bottom: false)
  /// // → SafeArea(bottom: false, child: MyPage())
  /// ```
  Widget ergoSafeArea({
    bool top = true,
    bool bottom = true,
    bool left = true,
    bool right = true,
  }) {
    return SafeArea(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: this,
    );
  }
}
