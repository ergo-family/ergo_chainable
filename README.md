# ergo_chainable

[![pub package](https://img.shields.io/pub/v/ergo_chainable.svg)](https://pub.dev/packages/ergo_chainable)
[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD--3--Clause-blue.svg)](https://github.com/ergo-family/ergo_chainable/blob/main/LICENSE)

**Fluent, chainable widget wrappers for Flutter.**
_Swift-inspired. Flutter-native. Zero dependencies. UI-kit agnostic._

`ergo_chainable` turns nested Flutter widget trees into readable, chainable expressions. Every `.ergoXxx()` method wraps the receiver in a real Flutter `Widget` — a `Padding`, `SizedBox`, `GestureDetector`, `ClipRRect`, etc. Not a custom wrapper.

**Zero runtime dependencies beyond `flutter/widgets`.** No Material, no Cupertino, no third-party packages.

---

## Table of Contents

- [Installation](#installation)
- [Why ergo_chainable](#why-ergo_chainable)
- [Chain Order (Outside-In)](#chain-order-outside-in)
- [API Reference](#api-reference)
  - [Padding](#padding)
  - [Sizing](#sizing)
  - [Alignment](#alignment)
  - [Clipping](#clipping)
  - [Background](#background)
  - [Interaction](#interaction)
  - [Visibility](#visibility)
  - [Transform](#transform)
  - [Safe Area](#safe-area)
  - [Box](#box)
- [Composition with the Ergo Family](#composition-with-the-ergo-family)
- [What ergo_chainable is NOT](#what-ergo_chainable-is-not)
- [License](#license)

---

## Installation

```yaml
dependencies:
  ergo_chainable: ^1.0.0
```

```dart
import 'package:ergo_chainable/ergo_chainable.dart';
```

**Zero runtime dependencies.** Only `flutter/widgets`. No `material`, no `cupertino`.

---

## Why `ergo_chainable`?

Flutter's widget tree is **inside-out**. Every wrapper is nested:

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: ColoredBox(
    color: const Color(0xFF2196F3),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: GestureDetector(
        onTap: _handleTap,
        child: const Text('Hello'),
      ),
    ),
  ),
)
```

`ergo_chainable` turns this into a **top-to-bottom chain**:

```dart
const Text('Hello')
  .ergoTap(_handleTap)
  .ergoPad(16)
  .ergoBackground(const Color(0xFF2196F3))
  .ergoClipRRect(12)
```

**Reads like a sentence.** Every method returns a real `Widget` — a `Padding`, `ColoredBox`, `ClipRRect`, `GestureDetector`, etc.

**Key facts:**

- **Works on any widget** — `Text`, `Icon`, `Image`, `Container`, `Row`, `ElevatedButton`, custom widgets, anything.
- **Every `.ergoXxx()` returns a real Flutter `Widget`** — not a custom `ErgoChain` type.
- **Zero runtime dependencies** — pure `flutter/widgets` primitives.
- **Collision-proof** — every method uses the `.ergo` prefix. No conflict with `flutter_animate`, `sizer`, or hand-rolled extensions.
- **Wrap-only** — never restyles a widget. `Column(spacing: 8)` stays a constructor parameter; `.ergoGap()` does not exist.

---

## Chain Order (Outside-In)

`ergo_chainable` follows the **SwiftUI convention** — chains read **outside-in**. The first method is the innermost wrapper; the last is the outermost.

```dart
const Text('Hello')
  .ergoPad(16)                              // innermost: Padding wraps Text
  .ergoBackground(const Color(0xFF2196F3))  // next: ColoredBox wraps Padding
  .ergoClipRRect(12)                        // outermost: ClipRRect wraps ColoredBox
```

**Equivalent to:**

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: ColoredBox(
    color: const Color(0xFF2196F3),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: const Text('Hello'),
    ),
  ),
)
```

**Reads naturally:** "text, padded, on a blue background, clipped with radius 12."

---

## API Reference

All methods are extension methods on `Widget`. Every method returns a `Widget`.

### Padding

| Method                                     | Wraps in                        |
| ------------------------------------------ | ------------------------------- |
| `.ergoPad(double all)`                     | `Padding(EdgeInsets.all(all))`  |
| `.ergoPadOnly({left, top, right, bottom})` | `Padding(EdgeInsets.only(...))` |
| `.ergoPadEdge(EdgeInsetsGeometry padding)` | `Padding(padding: padding)`     |

```dart
const Text('Hi').ergoPad(16)
const Text('Hi').ergoPadOnly(left: 16, top: 8)
const Text('Hi').ergoPadEdge(const EdgeInsets.fromLTRB(8, 16, 8, 16))
```

### Sizing

| Method                                        | Wraps in                   |
| --------------------------------------------- | -------------------------- |
| `.ergoSized({double? width, double? height})` | `SizedBox(width, height)`  |
| `.ergoWidth(double width)`                    | `SizedBox(width: width)`   |
| `.ergoHeight(double height)`                  | `SizedBox(height: height)` |
| `.ergoExpanded({int flex = 1})`               | `Expanded(flex: flex)`     |

```dart
const Text('Hi').ergoSized(width: 200, height: 50)
const Text('Hi').ergoWidth(200)
const Text('Hi').ergoHeight(50)
Row(children: [const Text('Hi').ergoExpanded()])
```

> **Note:** `SizedBox` constrains the layout box. It does not clip the child's painting. To clip, chain `.ergoClipRRect()` or `.ergoClipOval()`.

### Alignment

| Method                                    | Wraps in                      |
| ----------------------------------------- | ----------------------------- |
| `.ergoCenter()`                           | `Center`                      |
| `.ergoAlign(AlignmentGeometry alignment)` | `Align(alignment: alignment)` |

```dart
const Text('Hi').ergoCenter()
const Text('Hi').ergoAlign(Alignment.topLeft)
const Text('Hi').ergoAlign(AlignmentDirectional.centerStart)
```

### Clipping

| Method                          | Wraps in                                                 |
| ------------------------------- | -------------------------------------------------------- |
| `.ergoClipRRect(double radius)` | `ClipRRect(borderRadius: BorderRadius.circular(radius))` |
| `.ergoClipOval()`               | `ClipOval`                                               |

```dart
const Text('Hi').ergoClipRRect(12)
const Image(image: ...).ergoClipOval()
```

### Background

| Method                         | Wraps in                   |
| ------------------------------ | -------------------------- |
| `.ergoBackground(Color color)` | `ColoredBox(color: color)` |

```dart
const Text('Hi').ergoBackground(const Color(0xFF2196F3))
```

**Why `ColoredBox` not `Container`?** `ColoredBox` is the lightweight `flutter/widgets` primitive that paints only a color. No Material dependency. `Container` is heavier and has Material-theme-adjacent behavior in some configurations.

### Interaction

| Method                                                                                                                       | Wraps in                                           |
| ---------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------- |
| `.ergoTap(VoidCallback? onTap, {ErgoTapFeedback feedback = none, Color? highlightColor, Duration feedbackDuration = 150ms})` | `GestureDetector` (with optional feedback wrapper) |

**`ErgoTapFeedback` enum — 5 modes:**

| Value             | Visual                             | When to use                                              |
| ----------------- | ---------------------------------- | -------------------------------------------------------- |
| `none`            | No visual feedback (default)       | When the wrapped widget has its own press state          |
| `scale`           | Scale 1.0 → 0.96 on press          | Buttons, icons, cards                                    |
| `opacity`         | Opacity 1.0 → 0.7 on press         | Photos, list items, tiles                                |
| `highlight`       | Background color flash on press    | List items, chips, menu rows (requires `highlightColor`) |
| `scaleAndOpacity` | Scale 0.96 + opacity 0.85 on press | Premium buttons, hero cards                              |

```dart
// No feedback (default)
const Text('Tap me').ergoTap(() => print('tapped'));

// Scale feedback
const Text('Submit').ergoTap(_submit, feedback: ErgoTapFeedback.scale);

// Highlight feedback
const Text('Row').ergoTap(
  _onRowTap,
  feedback: ErgoTapFeedback.highlight,
  highlightColor: const Color(0xFFE3F2FD),
);
```

**Note:** `feedback: ErgoTapFeedback.highlight` requires `highlightColor` to be set. In debug mode, an `AssertionError` is thrown if it's null. In release mode, it silently falls back to no visual feedback.

### Visibility

| Method                         | Wraps in                    |
| ------------------------------ | --------------------------- |
| `.ergoOpacity(double opacity)` | `Opacity(opacity: opacity)` |

```dart
const Text('Hi').ergoOpacity(0.9)
```

> **Note:** `Opacity` is expensive for animations. For animated opacity, use `AnimatedOpacity` or `ergo_motion`'s `.ergoFade()` (when available).

### Transform

| Method                                              | Wraps in                                               |
| --------------------------------------------------- | ------------------------------------------------------ |
| `.ergoRotate(double angle, {Alignment? alignment})` | `Transform.rotate(angle: angle, alignment: alignment)` |

```dart
const Text('Hi').ergoRotate(0.5)
const Text('Hi').ergoRotate(math.pi / 2, alignment: Alignment.center)
```

> `angle` is in **radians** (Flutter's convention). For 90 degrees: `math.pi / 2` ≈ `1.5708`.

### Safe Area

| Method                                                                  | Wraps in                                 |
| ----------------------------------------------------------------------- | ---------------------------------------- |
| `.ergoSafeArea({top = true, bottom = true, left = true, right = true})` | `SafeArea(top:, bottom:, left:, right:)` |

```dart
const MyPage().ergoSafeArea()
const MyPage().ergoSafeArea(bottom: false)
```

### Box

| Method                                                                                        | Wraps in                                                   |
| --------------------------------------------------------------------------------------------- | ---------------------------------------------------------- |
| `.ergoBox({padding, color, gradient, radius, borderRadius, border, boxShadow, clip = false})` | `DecoratedBox` + optional `Padding` + optional `ClipRRect` |

```dart
// A card with shadow
const Text('Hello').ergoBox(
  padding: const EdgeInsets.all(16),
  color: const Color(0xFFFFFFFF),
  radius: 12,
  boxShadow: [
    BoxShadow(
      color: const Color(0x33000000),
      blurRadius: 8,
      offset: const Offset(0, 4),
    ),
  ],
)

// A gradient hero
const Text('Welcome').ergoBox(
  padding: const EdgeInsets.all(32),
  gradient: const LinearGradient(
    colors: [Color(0xFF2196F3), Color(0xFF4CAF50)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  radius: 16,
  clip: true,
)
```

**Parameters:**

- `padding` — adds `Padding` around the decorated box
- `color` / `gradient` — mutually exclusive background
- `radius` / `borderRadius` — mutually exclusive corner radius
- `border` — `Border` around the box
- `boxShadow` — list of `BoxShadow`
- `clip` — when `true`, wraps in `ClipRRect` to clip the child to the rounded corners

**No-args behavior:** if no decoration parameters are provided, `.ergoBox()` returns the receiver **unchanged** — no wrapper is added.

**What `.ergoBox()` does NOT support:** `margin`, `alignment`, `width`/`height`, `constraints`, `transform`, `foregroundDecoration`. Those are separate concerns — use `.ergoPad()`, `.ergoAlign()`, `.ergoSized()`, `.ergoRotate()`, or `Container` directly for advanced configuration.

---

## Composition with the Ergo Family

`ergo_chainable` is a **leaf package** — zero Ergo dependencies. It composes with other Ergo packages via `double` values.

### With `ergo_responsive`

`ergo_responsive` returns scaled values as `double`. `ergo_chainable` accepts `double`.

```dart
const Text('Hello')
  .ergoPad(16.ergoP)                              // scaled padding
  .ergoSized(width: 200.ergoW, height: 50.ergoH)  // scaled size
  .ergoClipRRect(12.ergoR)                        // scaled radius
```

### With `ergo_utils`

```dart
const Text('Hello')
  .ergoPad(16)
  .ergoTap(() => context.ergo.snackBar('Tapped!'))
```

### With raw Flutter

```dart
Column(
  spacing: 8,
  children: [
    Container(
      padding: const EdgeInsets.all(8),
      child: const Text('Raw Flutter'),
    ),
    const Text('Chainable')
      .ergoPad(8)
      .ergoBackground(const Color(0xFF2196F3)),
  ],
)
```

**`ergo_chainable` does not replace Flutter widgets.** It's opt-in. Use it where you want. Use raw Flutter where you want.

---

## What `ergo_chainable` is NOT

- ❌ **Not a replacement for Flutter widgets.** Every `.ergoXxx()` returns a real Flutter `Widget`.
- ❌ **Not a styling system.** No tokens, no theme scope, no variants. Use `mix` or your design system for that.
- ❌ **Not a restyling library.** `Column(spacing: 8)` stays as the constructor. `.ergoGap()` does not exist.
- ❌ **Not a Material/Cupertino library.** No `InkWell`, `Card`, `ElevatedButton`, `CupertinoButton`.
- ❌ **Not a scaling library.** `.ergoW`, `.ergoP` are in `ergo_responsive`.
- ❌ **Not a context library.** `context.ergo.snackBar()` is in `ergo_utils`.

---

## The Philosophy

**Three pillars:**

1. **Zero runtime dependencies** — only `flutter/widgets`. No Material, no Cupertino, no third-party packages.
2. **UI-kit agnostic** — works with any design system. No `Theme.of(context)`, no `Colors.*` from Material.
3. **Single responsibility** — wraps widgets. That's it.

**The golden rule:**

> **Wrap, don't restyle. Every `.ergoXxx()` wraps the receiver in a real Flutter widget. Every return value is a `Widget`. Zero `BuildContext`. Zero `Material`. Zero `Cupertino`. Zero dependencies.**

---

## License

BSD 3-Clause. See the [LICENSE](https://github.com/ergo-family/ergo_chainable/blob/main/LICENSE) file for details.
