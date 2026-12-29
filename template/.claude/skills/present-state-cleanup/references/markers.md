# Search markers for leftover tails

Use as case-insensitive searches over docs, comments, code and config. A hit is only a candidate: apply the line test from `SKILL.md`. Skip changelogs, migrations, generated and vendored files.

## English

History and change wording:
- `no longer`, `not anymore`, `anymore`, `any more`, `used to`, `previously`, `formerly`, `originally`, `was removed`, `were removed`, `has been removed`, `got rid of`, `dropped`, `replaced by`, `replaces the`, `instead of the old`, `old way`, `new way`, `now uses`, `now we`, `is now`, `are now`, `as of v`, `since v`, `migrated from`, `moved from`, `renamed from`, `renamed to`

Negations about absent things:
- `we don't use`, `we do not use`, `not used`, `unused`, `not needed`, `no need to`, `not required anymore`, `is gone`, `are gone`, `cancelled`, `canceled`, `abandoned`, `won't be`, `we no longer`

Deprecation and legacy:
- `deprecated`, `obsolete`, `outdated`, `stale`, `legacy`, `old version`, `v1 only`, `kept for compatibility`, `backward compat`, `backwards compat`, `for now`, `temporary`, `workaround`, `hack`, `compat shim`

Work markers:
- `TODO`, `FIXME`, `HACK`, `XXX`, `WIP`, `TBD`, `to be removed`, `remove later`, `remove after`, `will be removed`, `needs cleanup`

Comments about removed code:
- `removed`, `deleted`, `was here`, `used to be here`, `moved to`, `see old`, `old implementation`, `previous implementation`, `no-op`, `unused param`

Files and names that suggest leftovers:
- `*.old`, `*.bak`, `*.orig`, `*.tmp`, `*_old`, `*_bak`, `*_backup`, `*copy*`, `old_*`, `legacy_*`, `deprecated_*`, `tmp_*`, `scratch*`, `unused*`, `v1/`, `archive/`

Commented-out code:
- lines that start with a comment marker (`//`, `#`, `--`, `;`, `/*`) followed by code-like syntax (`;` at the end, `(...)`, `=`, `{`, `import`, `def`, `function`, `return`)

## Russian (Русский)

История и изменения:
- `больше не`, `более не`, `раньше`, `ранее`, `прежде`, `был ранее`, `было раньше`, `теперь`, `сейчас вместо`, `вместо старого`, `вместо прежнего`, `старый`, `старая`, `старое`, `прежний`, `бывший`, `переименован`, `перенесён`, `перенесен`, `заменён`, `заменен`, `заменяет`, `удалён`, `удален`, `убран`, `убрали`, `выпилен`, `отказались`, `отказ от`, `мигрировали`

Отрицания про отсутствующее:
- `не используем`, `не используется`, `не нужен`, `не нужна`, `не нужно`, `больше не нужен`, `отменён`, `отменен`, `отменено`, `не делаем`, `не создаём`, `не создаем`, `не поддерживается`, `не требуется`

Устаревшее:
- `устарел`, `устарело`, `устаревший`, `deprecated`, `легаси`, `наследие`, `временно`, `временное решение`, `костыль`, `заглушка`, `на время`, `пока что`

Пометки о работе:
- `TODO`, `FIXME`, `сделать`, `доделать`, `допилить`, `потом удалить`, `удалить после`, `будет удалён`, `будет удален`, `позже`

Комментарии про удалённый код:
- `удалено`, `убрано`, `было здесь`, `перенесено в`, `старая реализация`, `прежняя реализация`

## Cross-checks (not text markers)

- Every path, command, flag, env var, port, file name and symbol named in docs exists and behaves as written.
- Every source file, asset, script and config key is referenced from somewhere (build, code, docs, CI) or is an entry point.
- Every dependency in the manifest is imported or used by a tool.
- Every feature flag and config option is read by code and has more than one meaningful state.
- The same fact (version, command, layout, default) is not stated in two places with different values.
