# AML V2 ECS2 ARM Installer

This repository stores the ARM deployment media definition for AML V2.

It is not the business source-code repository. Java source, Vue source, and large binary payloads remain outside this repository.

## Scope

- Huawei Cloud ECS2 ARM installation runbooks.
- Service matrix for the ARM runtime package.
- Environment templates.
- Startup, stop, status, and preflight scripts.
- systemd unit templates.
- Release manifests and checksum records.

## Repository Boundary

Do include:

- Shell scripts.
- systemd service files.
- installation documentation.
- manifest files.
- migration wrappers or references.

Do not include:

- Java or Vue source code.
- `node_modules`.
- database dumps.
- generated JAR files.
- Vue `dist` payloads.
- passwords or production credentials.

## Current Baseline

- Source repository: `git@github.com:wuziqiang1985/rule_engine_v2.git`
- Source baseline candidate: `v2-cvm3-8080-sync-20260817`
- ARM deployment repository: `git@github.com:wuziqiang1985/rule_engine_v2_arm.git`
- ECS2 GA tag candidate: `v2-ecs2-arm-ga-20260817`

## Service Profiles

Core profile contains six services:

- `ras-center`
- `ras-auth`
- `ras-admin`
- `ras-model`
- `ras-alert`
- `ras-investigation`

Full V0 compatibility profile adds:

- `aml-common`
- `aml-cdd`
- `aml-core`

Deferred services for the first ECS2 package:

- `ras-config`
- `ras-gate`
- `ras-sysauth`
- `ras-mail`

