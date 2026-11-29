---
description: Запустить режим Swarm — несколько агентов в одной копии с общей доской
agent: forge-orchestrator
---

Запусти режим Swarm AgentForge для задачи: $ARGUMENTS

Порядок: опрос → spec → общая копия проекта → `forge-conductor` в режиме PLAN раздаёт доли и строки для `workflow/TASKS.md` → оркестратор добавляет задачи в реестр → параллельно запускаются 2–3 `forge-swarm-worker`, каждый делает `protocol.mjs claim N` → общий прогон тестов → `forge-conductor` в режиме ACCEPT выносит вердикт.

Помни: сабагенты не видят сообщения друг друга; координация идёт через `workflow/TASKS.md`, `claims/` и `LOG.md` протокола agent-workflow. Без моей команды не коммить и не применять изменения в основную ветку.
