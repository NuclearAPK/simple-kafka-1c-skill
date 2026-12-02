# Changelog

Формат — [Keep a Changelog](https://keepachangelog.com/ru/1.1.0/),
версии — [Semantic Versioning](https://semver.org/lang/ru/).

## [1.0.1] - 2026-12-02

### Исправлено

- Справочник `references/` в 1.0.0 был в неверной кодировке (кракозябры вместо русского текста):
  `scripts/sync-references.ps1` читал вывод `git show` в кодовой странице консоли. Скрипт исправлен.

### Изменено

- Справочник обновлён под компоненту 1.10.4 (лог служебных методов, пути к каталогу логов).

## [1.0.0] - 2026-12-02

### Добавлено

- Скилл `simple-kafka-1c` для компоненты SimpleKafka1C 1.10.3: правила вызова, индекс методов,
  справочник из документации компоненты.
- Плагин и маркетплейс Claude Code.
- Тестовые задачи `tests/evals.json`, скрипт синхронизации справочника, скрипт проверки `scripts/validate.py`.

[1.0.1]: https://github.com/NuclearAPK/simple-kafka-1c-skill/releases/tag/v1.0.1
[1.0.0]: https://github.com/NuclearAPK/simple-kafka-1c-skill/releases/tag/v1.0.0
