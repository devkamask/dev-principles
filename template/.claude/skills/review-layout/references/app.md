# Mobile and desktop apps

## In the code

- **Redraws.** Building a screen does no heavy work. State lives as low in the tree as possible, so that a change redraws only the part it concerns.
- **Animations.** Move, scale and fade; do not animate the size or padding of large areas. The part that does not change is not rebuilt on every frame. Animations are released with the screen.
- **Off-screen layers.** Group transparency, masks, colour filters and complex clipping may need a separate layer, which is expensive. For a plain colour or image set transparency on it directly. For rounded corners use the shape of the background instead of clipping.
- **Background blur** is never animated and is limited to its own area. Several on one screen need a measurement.
- **Separate layers** for a part that redraws often next to a part that does not. Not everywhere: each one takes memory.
- **Lists.** Long lists create only the items near the screen. Nothing makes a long list measure all its items at once.
- **Images.** Decoded at the shown size, with space reserved.
- **Layout.** Sizes follow the available space. Safe areas, the open keyboard, right-to-left languages and the system text size are respected without overflow.
- **Accessibility.** Custom controls have a name and a role, decorative parts are hidden from the screen reader, the reading order matches the screen.
- **Embedded web pages** are heavy: not one per list item without a limit, and stopped off screen.

## On a device

- Measure a release-like build on a real device, the weakest one available. Debug builds and emulators do not show real speed.
- Target: a frame fits into 16 ms at 60 Hz and 8 ms at 120 Hz, building and drawing together. The profiler of the platform shows slow frames, extra redraws and off-screen layers.
- No overflow and no errors in the log at the sizes from the common list.
- Without a device, review the code and say plainly that speed was not measured.
