import 'package:flutter/widgets.dart';

/// Box decoration wrappers for [Widget].
extension ErgoChainableBoxX on Widget {
  /// Wraps the receiver in a decorated box.
  ///
  /// Supports the most common decoration options without the 11-parameter
  /// complexity of [Container]. For advanced configuration, use [Container]
  /// directly.
  ///
  /// Mutually exclusive pairs:
  /// - [color] / [gradient] — only one may be set at a time.
  /// - [radius] / [borderRadius] — only one may be set at a time.
  ///
  /// When [clip] is `true`, the child is clipped to the box's rounded
  /// corners via [ClipRRect]. When `false`, the child paints at full size
  /// — it may overflow the rounded background if it's larger than the box.
  ///
  /// If no decoration parameters are provided, the receiver is returned
  /// unchanged (no wrapper is added).
  ///
  /// ```dart
  /// const Text('Hi').ergoBox(
  ///   padding: const EdgeInsets.all(16),
  ///   color: const Color(0xFF2196F3),
  ///   radius: 12,
  /// )
  /// ```
  ///
  /// With shadow:
  /// ```dart
  /// const Text('Hi').ergoBox(
  ///   padding: const EdgeInsets.all(16),
  ///   color: const Color(0xFFFFFFFF),
  ///   radius: 12,
  ///   boxShadow: [
  ///     BoxShadow(
  ///       color: const Color(0x33000000),
  ///       blurRadius: 8,
  ///       offset: const Offset(0, 4),
  ///     ),
  ///   ],
  /// )
  /// ```
  Widget ergoBox({
    EdgeInsetsGeometry? padding,
    Color? color,
    Gradient? gradient,
    double? radius,
    BorderRadius? borderRadius,
    Border? border,
    List<BoxShadow>? boxShadow,
    bool clip = false,
  }) {
    // If nothing is set, return the receiver unchanged.
    if (padding == null &&
        color == null &&
        gradient == null &&
        radius == null &&
        borderRadius == null &&
        border == null &&
        boxShadow == null &&
        !clip) {
      return this;
    }

    final effectiveBorderRadius =
        borderRadius ?? (radius != null ? BorderRadius.circular(radius) : null);

    final decoration = BoxDecoration(
      color: color,
      gradient: gradient,
      border: border,
      borderRadius: effectiveBorderRadius,
      boxShadow: boxShadow,
    );

    Widget result = DecoratedBox(decoration: decoration, child: this);

    if (padding != null) {
      result = Padding(padding: padding, child: result);
    }

    if (clip && effectiveBorderRadius != null) {
      result = ClipRRect(borderRadius: effectiveBorderRadius, child: result);
    }

    return result;
  }
}
