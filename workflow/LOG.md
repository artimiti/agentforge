# LOG — журнал работ (дописывать СВЕРХУ, существующее не менять)

> Формат записи: первая строка — `## ` + `[дд.мм.гггг чч:мм] — <название задачи> — <ГОТОВА / ПРОДОЛЖЕНИЕ>`,
> дальше пункты `- Сделано: …`, `- Файлы: …`, `- Осталось / открытыми: …`.
> Одна запись ≤ 2500 символов: детали — здесь, в строке `workflow/TASKS.md` остаётся суть.

## [29.11.2026 21:40] — Убрать обязательный чек-ин из протокола — ГОТОВА
- Сделано: удалён пункт про обязательную первую строку из `AGENTS.md`; из `BRIEF_RULES` и первого запроса плагина убрана вставка чек-ина. Сохранены реестр сессий, захваты, recovery, баннеры и правило про незавершённую задачу — без неё падал один тест, она возвращена. Повторно прогнаны 99 тестов: 99 pass, 0 fail.
- Файлы: `AGENTS.md`, `.opencode/plugins/protocol/index.js`, `workflow/TASKS.md`, `workflow/LOG.md`.
- Осталось / открытыми: открытых задач нет. Коммит и push по-прежнему ждут отдельной команды.

## [29.11.2026 21:25] — Интегрировать agent-workflow в AgentForge — ГОТОВА
- Сделано: скопированы `workflow/`, плагин `.opencode/plugins/protocol`, `AGENTS.md` и флаг `PROTOCOL-ON` (без перезаписи нашего README/.gitignore); подставлены имя проекта и дата; в `.gitignore` добавлены runtime-файлы протокола. Агенты и документация переведены с `board.md` на `workflow/TASKS.md`, `claims/`, `LOG.md` и `protocol.mjs`. Прогнаны 99 тестов протокола и `protocol check`.
- Файлы: `AGENTS.md`, `.gitignore`, `workflow/*`, `.opencode/plugins/protocol/index.js`, `.opencode/agents/forge-*.md`, `.opencode/commands/*.md`, `.opencode/skills/agentforge/*`, `README.md`, `docs/*`.
- Осталось / открытыми: коммит и push отложены до отдельной команды; режимы Fusion, Фабрика, проверка в браузере и MCP — следующие этапы.

## [29.11.2026 21:08] — Шаблон установлен — ГОТОВА
- Сделано: развёрнут шаблон системы контроля проекта — правила `AGENTS.md`, протокол
  (`workflow/`: STATUS, TASKS, LOG, state.json, `tools/protocol.mjs`), плагин OpenCode,
  структура `project/` (спеки, референсы, планы модулей, roadmap). `git init` + первый коммит,
  самопроверка `protocol check` — расхождений нет.
- Файлы: `AGENTS.md`, `README.md`, `.gitignore`, `workflow/*`, `project/*`,
  `.opencode/plugins/protocol/index.js`.
- Осталось / открытыми: задача №1 — прочитать `AGENTS.md` и подогнать шаблон под проект
  (заполнить README/STATUS, проверить `project/specs/INDEX.md`). Демо-файлы можно удалить.
