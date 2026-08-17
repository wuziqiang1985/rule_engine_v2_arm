# ECS2 Service Matrix

## Profiles

| Profile | Services | Purpose |
|---|---|---|
| Core | `ras-center`, `ras-auth`, `ras-admin`, `ras-model`, `ras-alert`, `ras-investigation` | Current model/rule/alert baseline |
| Full V0 compatibility | Core plus `aml-common`, `aml-cdd`, `aml-core` | Restored Evaluation and Supervision pages |

## Core Services

| Service | Port | Required | Notes |
|---|---:|---|---|
| `ras-center` | 8761 | Yes | Eureka registry |
| `ras-auth` | 8777 | Yes | Compatibility auth service |
| `ras-admin` | 8762 | Yes | Users, dictionaries, button permissions |
| `ras-model` | 8703 | Yes | Model, subject, staging table, risk factor, test run |
| `ras-alert` | 8701 | Yes | Alert list/detail/status APIs |
| `ras-investigation` | 8702 | Yes | Alert-detail investigation dependency |

## Optional Compatibility Services

| Service | Port | Required | Notes |
|---|---:|---|---|
| `aml-common` | 8710 | Optional | Legacy common APIs for restored pages |
| `aml-cdd` | 8711 | Optional | Evaluation pages |
| `aml-core` | 8712 | Optional | Supervision pages |

## Deferred Services

| Service | Decision |
|---|---|
| `ras-config` | Do not include in first ECS2 package |
| `ras-gate` | Do not include in first ECS2 package |
| `ras-sysauth` | Do not include; old license service remains out of V2 compatibility path |
| `ras-mail` | Defer until assignment/notification flows require it |

