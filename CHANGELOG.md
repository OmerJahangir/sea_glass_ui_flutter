## 0.2.0

* **Breaking:** requires Flutter 3.47.0 / Dart 3.13.0 or newer.
* Material widgets now come from the `material_ui` package instead of the
  deprecated `package:flutter/material.dart` library. Apps that use
  `SeaGlassMaterialTheme` or `SeaGlassPalette.fromColorScheme` should import
  `package:material_ui/material_ui.dart` as well.
* Animated showcase GIF in the README and pub.dev screenshots.
* Shorter package description, within pub.dev's 60–180 character limit.

## 0.1.1

* Attribution: each file adapted from Sea Glass for Compose now states what it
  was ported from and that it was modified, per Apache-2.0 section 4(b).
* NOTICE now lists exactly which parts were adapted, and no longer states a
  copyright line the original project does not declare.

## 0.1.0

* Initial release.
* `SeaGlass`, `SeaGlassSurface`, `SeaGlassButton` and `SeaGlassButton.icon`.
* `SeaGlassStyle` recipes (`reference`, `tumbled`, `quiet`), five palettes,
  rounded/capsule/disc shapes, and seeded tumble.
* `SeaGlassTheme` with inheritance and `SeaGlassMaterialTheme` for Material You.
* GPU fragment-shader body with cached geometry and a gradient fallback.
