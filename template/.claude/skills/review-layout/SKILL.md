---
name: review-layout
description: Проверка вёрстки и стилей после последнего коммита (веб и приложения) — не тормозит ли, не грузит ли графику, не прыгает ли, работает ли на разных устройствах, доступна ли людям с клавиатурой и программой чтения с экрана, хорошо ли выглядит экран целиком. Запускается в новой сессии после обычного ревью задачи с вёрсткой, до коммита.
model: opus
effort: medium
---

Review the layout and styles changed after the last commit: are they cheap to render, stable, accessible, and correct on every device, including weak phones, and does the whole screen look right.

The main question is the load on the device: is there a simpler or cheaper way to draw the same thing without losing the effect. Motion must feel smooth and cost little.

This review is separate from `review-changes`. Security, architecture, tests and whether the screen matches the design belong there. Do not repeat them here.

## Scope

- Changes: `git diff HEAD` plus untracked files from `git status --short`. Follow a style to where it is defined: shared tokens and components count when the change uses them.
- This skill knows nothing about the project. Read the project's instructions (`AGENTS.md` or `CLAUDE.md`), the task, and the design system they point to. If the project has its own layout rules (a skill such as `layout-rules`), they count too. They say how large the pages get, which effects are agreed, and any extra requirements to check. The design is agreed: propose a cheaper way to get the same look, never a different look. If the look itself is too expensive, say so and leave the decision to the person who owns the design.
- Web: read [references/web.md](references/web.md).
- Mobile and desktop apps: read [references/app.md](references/app.md).
- The pages describe the platform, not a framework. Rules of the framework the part is written in are in the documents of that part.

## Rules for both platforms

The author of the layout reads this section and the page of the platform before starting; the review checks against them.

1. **Motion is moderate and has a purpose:** it shows what changed, where something came from, or that an action worked. No decoration that runs forever; a loading indicator is the exception.
2. **Short:** durations and easing come from the design system if there is one, about 100–300 ms for feedback and transitions; only an effect the project has agreed on is longer. It never blocks input and can be interrupted.
3. **Few things move at once.** No long staggered entrances and no whole-page entrance on every visit.
4. **Move and fade, do not resize.** Animations change position, scale or opacity, not size, margins, shadows or blur.
5. **Reduced motion is respected:** with the system setting on, there is no movement and nothing is lost.
6. **Off screen means stopped:** animations, video and timers do not run when nobody sees them.
7. **Blur, large shadows, filters and masks are expensive.** Allowed where the design system has them, but static, on small areas, few on screen, and not stacked on each other. Judge the cost on the fullest page the project allows, not on one element.
8. **Nothing jumps:** space for images, fonts, late data and error messages is reserved, or their arrival does not move what the person is reading or pressing.
9. **Long lists** draw only what is near the screen.
10. **Simple structure:** no wrappers without a reason, no duplicated or unused styles, no fixed sizes that break with long text.
11. **The screen looks right as a whole,** not only the changed part. Things of the same kind have the same spacing, size and alignment; related things stand closer than unrelated ones; nothing looks torn off, crowded or out of line. This holds in every state: with a hint, an error, a message, long text.

## Accessibility

Contrast, focus ring and target size come from the design system; without one, use WCAG 2.2 AA. Check that the change works for a person who uses only a keyboard or a screen reader:

1. **Keyboard.** Everything that works with a mouse or a finger works from the keyboard, dragging and resizing included. Focus is visible, never trapped, and never hidden under a fixed panel.
2. **Order.** Focus and reading order match what is seen on the screen, also in a grid.
3. **Names and roles.** Every control has a name that says what it does. Native elements first, ARIA only where there is none. One main heading, no skipped levels, landmarks for the main parts.
4. **Windows and tabs.** A window takes focus when it opens, closes with Escape and gives focus back. Tabs follow the usual keyboard pattern.
5. **Changes are heard.** Errors are tied to their field. Messages such as "Saved" reach a screen reader without moving focus.
6. **Images.** A meaningful image has a text, a decorative one is hidden from the screen reader.

## The whole screen

After the checks of the change, look at each changed screen as a whole, the way a person sees it for the first time, in its different states. If something looks wrong, say so even if no other rule covers it, and measure it where possible, for example the gaps between the fields of a form.

- **Caused by the task under review, or fixable within it:** an ordinary finding, it goes into the list of fixes for the author of the layout.
- **Comes from somewhere else** (another screen, a shared component, the design itself): do not put it into the fixes. Report it separately, with the place and what looks wrong, so that the owner decides.

## Device check

Check the changed screens in the running app, not only in code:

- widths 320, 375, 768, 1280 and one very wide; a phone on its side;
- text enlarged to 200%, every language of the interface, very long names and messages;
- every colour theme, reduced motion;
- keyboard only: go through the whole changed screen;
- touch: targets at least 44 px, nothing works only on hover;
- notch and system bars, open keyboard: the field and the main button stay visible.

## Rules of the review

- Do NOT edit files, do NOT commit.
- Do NOT run whole test suites. Open only the changed screens and measure only what a finding or a checklist item needs. If something has no quick check, say in the report what is left to check.
- Prefer measurements. Separate what you measured from what you concluded from code. An emulated phone is not a real phone: list what needs one.
- Report only problems with a real effect on a person or device. A cheap one-time effect on a small element is fine. No optimization for its own sake.
- Answer in the language of the project's documentation. Keep code identifiers, commands and paths as is.

## Repeat review after fixes

When the fixes come, do not review the whole task again. Check that every item of the list is fixed, that the fixes broke nothing, and that nothing outside the list was changed. Report new problems only if the fixes caused them or they are serious. If you are told that this is the final check, do not look for new problems at all: only the items and extra changes.

## Output

Findings by severity (critical / important / minor). For each: `file:line`, what is wrong, on which device and how the person notices it, a suggested fix that keeps the look. Then short lists: what looks wrong but lies outside the task, what was measured with the numbers, and what was not checked. If nothing is found, say so in one line.
