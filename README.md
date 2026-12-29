# Принципы разработки

Заготовка для нового проекта: правила, порядок работы, навыки и пустые документы, на которые они ссылаются. Проект, начатый с неё, идёт по одному и тому же пути: фазы, задачи, тесты до кода, ревью в отдельных сессиях, согласования с владельцем.

## Что внутри

| Папка | Что это |
|---|---|
| [template/](template/) | Содержимое корня нового проекта. Копируется целиком, вместе со скрытой папкой `.claude` |
| [part-template/](part-template/) | Три файла для каждой части проекта: сервиса, сайта, библиотеки |

Главное в `template/`:

| Файл | Что это |
|---|---|
| [AGENTS.md](template/AGENTS.md) | Правила проекта. `CLAUDE.md` рядом только подключает их |
| [docs/WORKFLOW.md](template/docs/WORKFLOW.md) | Порядок работы: роли, фазы, задачи, модели, ревью, ветки |
| [docs/phases/TEMPLATE](template/docs/phases/TEMPLATE/) | Шаблон файлов задачи |
| `.claude/skills` | Навыки, которые называют правила |
| `.claude/hooks`, `.claude/settings.json` | Форматирование файла после каждой правки |
| Остальное в `docs/` | Заготовки документов: заголовки и пояснение, что туда писать |

Чужие навыки, текст лицензии лежит в папке каждого:

- `ui-ux-pro-max`: [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), MIT.
- `frontend-design`: [anthropics/skills](https://github.com/anthropics/skills/tree/main/skills/frontend-design) от Anthropic, Apache 2.0.
- `surgical-senior`: переработка [Ponytail](https://github.com/DietrichGebert/ponytail) и [правил по мотивам Карпати](https://github.com/multica-ai/andrej-karpathy-skills), оба MIT.

## Как начать проект

1. Скопируй содержимое `template/` в пустую папку проекта:

   ```bash
   cp -r ~/dev/dev-principles/template/. ~/dev/{{проект}}/
   ```

2. Найди места, которые надо заполнить, они отмечены двойными фигурными скобками:

   ```bash
   grep -rn '{{' AGENTS.md docs .claude/hooks .claude/skills/layout-rules .claude/skills/review-changes
   ```

3. Заполни с главной сессией `docs/PRODUCT.md`, `docs/ARCHITECTURE.md` и `docs/ROADMAP.md`, потом первые фазы в `docs/phases/README.md`. Пояснения в заготовках после этого удали.
4. Для каждой части скопируй в её папку `part-template/` и добавь строку в таблицу «Части проекта» в `AGENTS.md`. В `docs/design` эти файлы уже есть.
5. Заведи `.gitignore`: секреты и `.env`, `.claude/settings.local.json`, `.claude/worktrees/`.
6. Впиши форматирование для языков проекта в `.claude/hooks/format-file.sh`. Хуку нужна программа `jq`.
7. На сервере репозитория защити `main` и сделай проверки CI обязательными: порядок работы рассчитывает, что PR с красными проверками слить нельзя.

## На что рассчитано

На монорепозиторий из частей на разных технологиях, которые общаются по контрактам. Стека в правилах нет: он записывается в `docs/ARCHITECTURE.md`, а особенности языка или фреймворка — в документах части, которая на нём написана.

В проекте поменьше убери лишнее: одна часть — не нужны `contracts/`, нет интерфейса — не нужны `docs/design`, холст и навыки вёрстки.
