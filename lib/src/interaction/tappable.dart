import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import 'interaction.dart';

/// Internal [StatefulWidget] that drives tap feedback animations.
///
/// Not exported by the barrel. Created only by [ErgoChainableInteractionX.ergoTap]
/// when [ErgoTapFeedback] is not [ErgoTapFeedback.none].
class ErgoTappable extends StatefulWidget {
  /// Creates an [ErgoTappable].
  const ErgoTappable({
    super.key,
    required this.onTap,
    required this.feedback,
    required this.feedbackDuration,
    this.highlightColor,
    required this.child,
  });

  /// The tap handler.
  final VoidCallback? onTap;

  /// Which visual feedback to show.
  final ErgoTapFeedback feedback;

  /// Duration of the feedback animation.
  final Duration feedbackDuration;

  /// Background color for [ErgoTapFeedback.highlight].
  final Color? highlightColor;

  /// The wrapped widget.
  final Widget child;

  @override
  State<ErgoTappable> createState() => _ErgoTappableState();
}

class _ErgoTappableState extends State<ErgoTappable> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails _) => _setPressed(true);
  void _handleTapUp(TapUpDetails _) => _setPressed(false);
  void _handleTapCancel() => _setPressed(false);

  @override
  Widget build(BuildContext context) {
    final gesture = GestureDetector(
      onTap: widget.onTap,
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      behavior: HitTestBehavior.opaque,
      child: widget.child,
    );

    return switch (widget.feedback) {
      ErgoTapFeedback.none => gesture,
      ErgoTapFeedback.scale => AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: widget.feedbackDuration,
          curve: Curves.easeOut,
          child: gesture,
        ),
      ErgoTapFeedback.opacity => AnimatedOpacity(
          opacity: _isPressed ? 0.7 : 1.0,
          duration: widget.feedbackDuration,
          curve: Curves.easeOut,
          child: gesture,
        ),
      ErgoTapFeedback.highlight => AnimatedContainer(
          duration: widget.feedbackDuration,
          curve: Curves.easeOut,
          color: _isPressed ? widget.highlightColor : null,
          child: gesture,
        ),
      ErgoTapFeedback.scaleAndOpacity => AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: widget.feedbackDuration,
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            opacity: _isPressed ? 0.85 : 1.0,
            duration: widget.feedbackDuration,
            curve: Curves.easeOut,
            child: gesture,
          ),
        ),
    };
  }

  void _setPressed(bool pressed) {
    if (_isPressed == pressed) return;
    if (!mounted) return;

    // The gesture recognizer may fire `onTapCancel` during its disposal
    // inside `BuildOwner.finalizeTree`. At that moment the widget tree is
    // locked and `setState` is forbidden. Check the scheduler phase and
    // defer to a post-frame callback if we are inside a frame.
    if (SchedulerBinding.instance.schedulerPhase != SchedulerPhase.idle) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_isPressed == pressed) return;
        setState(() => _isPressed = pressed);
      });
      return;
    }

    setState(() => _isPressed = pressed);
  }
}
