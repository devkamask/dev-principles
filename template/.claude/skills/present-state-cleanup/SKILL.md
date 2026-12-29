---
name: present-state-cleanup
description: Bring a repository, its documentation, agent instructions (AGENTS.md, CLAUDE.md, rules files), comments and code in line with what exists right now, by removing leftovers of past decisions. Use when the user asks to tidy up, clean up docs, remove stale notes, remove leftovers or tails, "навести порядок", "убрать хвосты", "привести доки в соответствие", or when preparing a release, finishing a series of rework or refactors, or after a design or data-schema change. Finds and removes or rewrites negations about removed things ("X is no longer used"), history notes ("was A, now B", "instead of the old"), deprecated/legacy markers, finished TODOs, dead code, unused files and flags, dangling references and duplicated or contradicting docs. Produces small safe edits and a report of what was removed, rewritten, kept and left for a human decision.
---

# Present-state cleanup

## Principle

The repository, and above all its docs, agent instructions, comments and code, describes **only what exists now**. History lives in git and the changelog, not in the description of how things work.

Iterative work (especially with AI agents) leaves tails of past decisions: dead code, unused files and flags, outdated sections. The most insidious tails are negations and history notes left after something was removed: "X is no longer used", "Y was dropped", "we don't create PRs" where nobody would have by default, "was A, now B", "instead of the old mechanism". To a new reader this is noise, and sometimes misleading.

## The line test

For every suspicious line ask: **"If this line were deleted, would a new reader or agent do something wrong?"**

- **No** → delete the line.
- **Yes** → rewrite it as a current rule with its reason, with no mention of the past.

A prohibition is worth keeping only when, by default, a person or agent would act the other way and that would be a mistake. Then state it as a present rule plus why.

## Catalog of tails (before → after)

1. **Negation about something removed.**
   Before: "challenges.json next to the exe is no longer needed." → After: delete. (The current layout section already says where data lives.)
2. **Negation of an unused option that nobody would assume.**
   Before: "RetroAchievements is not used, no keys required." → After: delete.
3. **History note.**
   Before: "Previously config was YAML, now it is TOML." → After: "Config is TOML (`config.toml`)."
4. **"Instead of the old ..." / "replaces ..." wording.**
   Before: "The scheduler replaces the old cron wrapper." → After: "The scheduler runs periodic jobs."
5. **Deprecated / legacy / outdated markers on things that are gone.**
   Before: "`overrides.json` (outdated)" while nothing reads it → After: delete the line and the file if unused. If the thing is still used, drop the marker only if it is false; if truly deprecated and still shipped, keep it as a current rule: "Use `new_api()`; `old_api()` is kept for plugin X until v3."
6. **Prohibition that is the default anyway.**
   Before: "Do not create pull requests." (no workflow anywhere suggests PRs) → After: delete. Keep when the default would be the opposite: "Commit directly to `main`; the release script tags from it."
7. **TODO / FIXME / HACK about finished work.**
   Before: `// TODO: add retry` above working retry logic → After: delete the comment.
8. **Comments about removed code.**
   Before: `// removed the cache layer here` → After: delete.
9. **Commented-out code.** Delete (git keeps it) unless it is a deliberate, explained example.
10. **Dead functions, types, flags, env vars, config keys, dependencies.** Verify no references (including dynamic, reflection, config files, scripts, CI), then remove.
11. **Files and folders nothing references** (old scripts, fixtures, assets, backup copies like `*.old`, `*_bak`, `copy of ...`). Verify, then remove.
12. **References to paths, commands, symbols or URLs that do not exist.**
    Before: "See `docs/setup.md`" (file is gone) → After: point to the right file, or delete.
13. **Duplicated information in several places.** Keep one authoritative place, replace the others with a link or delete them.
14. **Docs contradicting code** (wrong command, port, default value, option name, directory layout). The code and the actual behavior win: fix the docs.
15. **Defaults stated as news.**
    Before: "Tests are now run with `make test`." → After: "Run tests with `make test`."

More search markers (English and Russian): see `references/markers.md`.

## What NOT to touch

- `CHANGELOG`, release notes, migration guides, upgrade notes: they are historical by nature.
- Git history, tags, and anything about rewriting it.
- Database migrations and other append-only records (schema migrations, ADRs marked as decisions log, audit logs).
- Explicit current constraints that really prevent a mistake (rewrite them with a reason, but do not delete).
- Legal text: licenses, notices, terms, copyright headers.
- Public API, exported symbols, CLI flags, file formats and config keys: remove only when you have established there are no external consumers. Otherwise list them in the report.
- Generated files, vendored code, lockfiles.
- Third-party content and test fixtures that intentionally contain old data.

## Evidence and checking

1. **Every finding has evidence.** Quote the line and name its place, show what the code or the file system says, and say what a person sees in the product, if it concerns them. Read the lines around it: a sentence may be about another case than it seems. A finding without evidence, or one that contradicts what the owner has seen, is a question, not a fact.
2. **Check every item yourself before the owner sees it:** try to disprove it, with the evidence in hand. Drop what does not stand, or turn it into a question. Do not start separate sessions to check the list. A subagent may gather evidence, but the conclusion is yours.
3. **Work in small parts,** one topic at a time: a guide, plans, pictures, code. Each item is in plain words: what it says, what it will say, and whether anything changes in the product. The owner must be able to decide without reading code.

## Procedure

1. **Inventory.** Read the top-level layout, README, agent instruction files, build and CI config. Find entry points and what is actually built, run, shipped. Note which directories, modules, flags and config keys are really used. Check which branch you are on; if the project uses git, create a dedicated branch for the cleanup.
2. **Find tails.**
   - Search for markers (English and Russian) from `references/markers.md` across docs, comments, code and config.
   - Cross-check docs against code: every command, path, option, env var, port, default and file name mentioned in docs must exist and behave as written.
   - Find unreferenced files, symbols, flags and dependencies using the project's own tools (search, linters, unused-code and dependency checkers) plus plain text search for each candidate name.
3. **Decide for each finding.** Exactly one of:
   - **Delete**: the line test says it is not needed, or the code/file is verifiably unused.
   - **Rewrite in present tense**: the information is needed, only the history framing is not. State the current rule, with the reason if it prevents a mistake.
   - **Keep, with reason**: historical by nature (see above), or a real constraint.
   - **Escalate**: there is no evidence, usage is unclear, possible external consumers, or the intent is ambiguous. Do not change it; put it in the report.
4. **Check the list and agree on it with the owner**, part by part, as described in "Evidence and checking". Edit a part only after the owner's yes.
5. **Edit in small logical steps.** One kind of change per step (for example docs only, then comments, then dead code, then unused files). When code changes, build and run the tests (and the linter if there is one) after each step. If a check fails because of your change, revert that step and move the item to the report. Commit each step separately when git is available.
6. **Report** (see below).

## Rewriting rules

- Write in the present tense about the current system. No "now", "no longer", "anymore", "already", "finally", "new", "old", "former", "previously", "instead of".
- Describe what the thing **is** and **does**, not what it replaced.
- A kept prohibition: "Do not X, because Y." Not "We stopped doing X."
- Do not replace one tail with a new one: do not add notes like "(cleaned up)" or "(removed in vN)".
- Prefer deleting over rewording when the surrounding text already says everything needed.
- Keep the author's structure and tone; change as little as the principle requires.

## Safety

- Never delete something whose usage you have not checked. Doubt means report, not delete.
- Do not change program behavior for the sake of tidiness. Removing code that is truly unreachable is fine; "simplifying" live logic is not part of this task.
- Search for dynamic use before removing: string-built names, reflection, plugin loading, templates, scripts, CI, docs of other tools, external configs.
- Work on a branch when git is present; keep the working tree recoverable. Do not rewrite history, force-push, or merge.
- Do not touch files you were not asked to clean up (other projects, vendored code, user data).
- If tests or the build were already failing before you started, say so and compare against that baseline.

## Final report

Give the user a short structured report:

- **Removed**: what was deleted (files, code, lines), grouped by kind, with the reason it was verified unused.
- **Rewritten**: before → after for notable lines.
- **Kept**: items that look like tails but were kept, and why (historical files, real constraints, external API).
- **For your decision**: doubtful items, with what you found and your recommendation.
- **Checks**: build, tests and linters run, and their result.

## Резюме для пользователя (RU)

Навык приводит репозиторий, доки, инструкции для агентов, комментарии и код в соответствие с текущим состоянием: описывается только то, что есть сейчас, история остаётся в git и changelog. Тест для каждой строки: «если её удалить, сделает ли новый читатель что-то неправильно?». Нет — удалить; да — переписать как текущее правило с причиной, без прошлого. Не трогаются CHANGELOG, миграции, юридические тексты, реальные ограничения и публичный API с возможными внешними потребителями. Порядок работы: инвентаризация, поиск хвостов по маркерам (en/ru) и сверка доков с кодом, решение по каждому (удалить / переписать / оставить / вынести на решение), малые правки в отдельной ветке со сборкой и тестами, итоговый отчёт. Сомнительное не удаляется, а попадает в отчёт. У каждой находки есть доказательство, список до показа владельцу сессия проверяет сама, без отдельных проверяющих сессий, работа идёт небольшими частями и простыми словами.
