# simple-kafka-1c-skill

[![License](https://img.shields.io/badge/license-Apache%202.0-blue.svg)](LICENSE)

Скилл для [Claude Code](https://claude.com/claude-code), который помогает писать код 1С:Предприятие
(BSL) с внешней компонентой [Simple Kafka Adapter](https://github.com/NuclearAPK/Simple-Kafka_Adapter)
(`AddIn.*.simpleKafka1C`).

Без скилла модель не знает API компоненты и выдумывает методы. Со скиллом она берёт
сигнатуры из документации и соблюдает правила, без которых код ломается: изолированное
подключение, проверку результата функций, передачу меток времени Строкой, ручную фиксацию
смещений, обработку неустранимых ошибок SSL/SASL.

## Что внутри

| Путь | Назначение |
|---|---|
| `skills/simple-kafka-1c/SKILL.md` | правила и индекс всех методов компоненты |
| `skills/simple-kafka-1c/references/` | документация компоненты: продюсер, консьюмер, транзакции, Admin API, ACL, очереди, Avro, Protobuf, Schema Registry, ошибки подключения |
| `tests/evals.json` | тестовые задачи для проверки скилла |
| `scripts/sync-references.ps1` | обновление `references/` из репозитория компоненты |

Версия компоненты, под которую собран справочник, указана в `SKILL.md` и `CHANGELOG.md`.

## Установка

### Как плагин Claude Code

```text
/plugin marketplace add NuclearAPK/simple-kafka-1c-skill
/plugin install simple-kafka-1c@simple-kafka-1c
```

### Вручную

Скопируйте папку `skills/simple-kafka-1c` в `~/.claude/skills/` (для всех проектов) или
в `.claude/skills/` вашего проекта 1С.

## Использование

Скилл срабатывает сам, когда в запросе речь о Kafka из 1С. Примеры:

- «Напиши регламентное задание, которое читает топик orders пачками и фиксирует смещение после обработки»
- «Сбрось офсеты группы billing на 1 ноября»
- «ОтправитьСообщениеСОжиданиемРезультата возвращает ошибку certificate verify failed, что делать?»

## Обновление справочника

После выхода новой версии компоненты:

```powershell
./scripts/sync-references.ps1 -ComponentRepo C:\path\to\Simple-Kafka_Adapter
```

Затем проверьте индекс методов в `SKILL.md`, обновите номер версии и `CHANGELOG.md`.

## Участие

См. [CONTRIBUTING.md](CONTRIBUTING.md). Ошибки и предложения — в [Issues](https://github.com/NuclearAPK/simple-kafka-1c-skill/issues).
Вопросы по самой компоненте — в [её репозиторий](https://github.com/NuclearAPK/Simple-Kafka_Adapter/issues).

## Лицензия

[Apache License 2.0](LICENSE).
