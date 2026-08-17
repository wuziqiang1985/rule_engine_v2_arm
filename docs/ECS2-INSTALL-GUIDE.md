# ECS2 ARM Installation Guide

## 1. Preflight

Run:

```bash
bash scripts/ecs2-preflight.sh
```

Capture the output before installing dependencies.

## 2. Package Layout

The final package should be extracted under:

```text
/opt/aml-v2/
```

Expected runtime layout:

```text
/opt/aml-v2/
  current/
    backend/
    web/
    portal/
  releases/
  db-dump/
  scripts/
```

## 3. Startup Profiles

Core:

```bash
bash scripts/ecs2-start.sh core
```

Full V0 compatibility:

```bash
bash scripts/ecs2-start.sh full
```

## 4. Validation

```bash
bash scripts/ecs2-status.sh
```

Then verify:

- 8080 Vue
- 8081 Portal
- model list
- subject list
- staging table list
- alert list/detail
- Portal embedded 8080 pages using the current host, not `127.0.0.1`

