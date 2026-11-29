# Установка и проверка

## Установка в свой проект

1. Скопируйте каталог `.opencode/` в корень проекта, где будет работать OpenCode.
2. Перезапуск не нужен: OpenCode подхватывает агентов, скиллы и команды из `.opencode/` автоматически; при необходимости `/reload`.
3. Проверьте, что доступны команды `/forge`, `/forge-interview`, `/forge-review`, а в каталоге агентов видны `forge-*`.

## Git

Пайплайн использует встроенный инструмент OpenCode `worktree_create`. Ему нужен доступный git.

Проверка:

```sh
git --version
```

Если git портативный и не в PATH, задайте переменную окружения `AGENTFORGE_GIT` с полным путём к `git.exe` и/или добавьте папку `cmd` portable git в PATH сессии. Типичные размещения на Windows:

- `<папка PortableGit>\cmd\git.exe`
- `C:\Program Files\Git\cmd\git.exe`

Проверить заданный путь можно так:

```powershell
& $env:AGENTFORGE_GIT --version
```

Для переносимости между машинами не хардкодьте эти пути в агенты: используйте переменную окружения. Готовый поисковик лежит в `.opencode/skills/agentforge/scripts/find-git.ps1`:

```powershell
& .\.opencode\skills\agentforge\scripts\find-git.ps1
```

Он печатает путь к git.exe, проверяя сначала `AGENTFORGE_GIT`, потом PATH, потом известные портативные размещения.

Если встроенный `tools.opencode.worktree_create` вернул «Unable to create worktree», используйте fallback:

```powershell
& .\.opencode\skills\agentforge\scripts\create-worktree.ps1 -Name forge-my-task
```

Скрипт создаст ветку с этим именем и копию в `.worktrees/`, затем напечатает абсолютный путь. Каталог `.worktrees/` уже исключён в `.gitignore`.

## Демо-проект

В `examples/demo-app/` лежит минимальный проект на Node.js:

```sh
cd examples/demo-app
node --test
```

Функция в `src/price.js` намеренно неполная. Это полигон для шага «тесты до кода»: исполнитель должен сначала добавить тесты, увидеть красный результат, затем дописать реализацию и увидеть зелёный.

## Протокол agent-workflow

В репозиторий встроен протокол `agent-workflow`: `workflow/STATUS.md`, `workflow/TASKS.md`, `workflow/LOG.md`, `workflow/state.json` и CLI `workflow/tools/protocol.mjs`. Плагин `.opencode/plugins/protocol` ведёт реестр активных сессий и захватов задач, поэтому агенты видят, кто что взял, а незавершённую работу не продолжают без решения пользователя.

Проверка после установки:

```powershell
node --test
node workflow/tools/protocol.mjs check
```

Протокол включается файлом `workflow/PROTOCOL-ON`; удаление файла его выключает. Подробные правила — в `AGENTS.md`.

## Проверка всего конвейера

1. Откройте сессию OpenCode в корне AgentForge (или в своём проекте со скопированным `.opencode/`).
2. `/forge Дописать функцию total в демо-проекте`
3. Ответьте на вопросы оркестратора.
4. Утвердите запись spec и создание worktree.
5. Сверьте, что исполнитель прислал красный и зелёный выводы тестов, а ревьюер вынес вердикт.
6. Только после этого решите, применять ли изменения.

## Публикация на GitHub

Перед публикацией:

- добавьте `LICENSE` (например, MIT);
- убедитесь, что в `.agentforge/` и документации нет ключей и приватных путей;
- замените локальные примеры путей в этом файле на нейтральные;
- проверьте, что `.gitignore` исключает `node_modules/` и временные артефакты.
