# Web

## In the code

- **The cheapest way to the same result.** Among ways that look and behave the same, take the one that is cheapest to render. Simple movement and fading are usually cheaper in CSS, so do not use JavaScript for them. JavaScript is right in two cases: CSS cannot do it, or can only with a tangled or unreliable trick (dragging blocks); or JavaScript clearly saves rendering work (drawing only the visible part of a long list, stopping animations off screen, measuring a block once and moving it with `transform` instead of animating its size). In the second case the author says what it saves, and the review checks it. CSS is not cheap by itself: the rules below apply to it too. The look is not changed for speed: that is not for the author or the review to decide.
- **Animated properties.** `transform` and `opacity` are the default. Animating `width`, `height`, `top`, `left`, `margin`, `grid-template-*` recalculates the layout; `box-shadow`, `filter`, `background` repaint. Acceptable only on a small isolated element. `transition: all` is a finding.
- **`backdrop-filter` and `filter: blur()`** are never animated and do not cover the whole screen without need. Watch for fixed panels with blur: they are redrawn on every scroll. With no support for the filter the text must stay readable.
- **`will-change`** only on an element that is about to move, removed afterwards. Never on lists of elements.
- **Scrolling.** No styles changed from a `scroll` handler: use `position: sticky`, `IntersectionObserver` or CSS scroll timelines with a working fallback. Listeners for `touchstart`, `touchmove` and `wheel` are passive where they do not cancel the event.
- **Measuring.** Size reads (`getBoundingClientRect`, `offsetHeight`) are not mixed with style writes in one frame. `requestAnimationFrame` loops have a stop condition, and timers and observers are cleaned up when the component goes away.
- **Framework.** Transitions that run in CSS are preferred over those that run JavaScript every frame. Items of a list have stable keys. Reordering is not animated on long lists.
- **Images.** `width` and `height` or `aspect-ratio`, a size suited to the screen, `loading="lazy"` below the first screen and never on the main image of the first screen.
- **Fonts.** Only the needed weights and subsets, `font-display` set, a fallback with close metrics.
- **Long pages.** `content-visibility: auto` with `contain-intrinsic-size` for heavy blocks below the first screen, checked for jumps while scrolling.
- **Phone.** `dvh`/`svh` instead of `100vh` for full-height screens, `env(safe-area-inset-*)` at the edges, input text at least 16 px so that iOS does not zoom in, `:hover` effects inside `@media (hover: hover)`.
- **Direction.** Logical properties (`margin-inline`, `inset-inline`), so that right-to-left languages work.
- **New CSS features** work in current Chrome, Safari and Firefox, or have a fallback.

## In the browser

Use the built-in browser. Measure a production build, not the dev server.

- No horizontal scroll: `document.documentElement.scrollWidth <= innerWidth` at each width.
- Layout shift: `PerformanceObserver` with `layout-shift`, `buffered: true`. Target: CLS 0.1 or less, and no visible jump.
- Long tasks: `PerformanceObserver` with `longtask` while loading and using the screen. Anything over 50 ms needs an explanation.
- Main content: `largest-contentful-paint`, target 2.5 s or less. On a local machine the number only shows a gross problem.
- Running animations: `document.getAnimations()` on an idle page is empty.
- Count elements with a computed `backdrop-filter` or `filter`, and note their size.
- Accessibility: read the page as an accessibility tree and walk through it with Tab. If the project has an automatic check (axe), it passes; it finds only a part of the problems and does not replace the walk.
- A hidden browser pane distorts timing: show it before measuring.

Safari, a weak Android phone and real screen readers (TalkBack, VoiceOver) cannot be checked here. Name what to try on them.
