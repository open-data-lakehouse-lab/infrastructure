# Automation Conventions

This document defines the conventions for infrastructure automation.

## General Conventions

| Convention | Description |
|---|---|
| Safe Scripts | All scripts must be non-destructive and safe to run. |
| Idempotency | Automation should be repeatable without side effects. |
| No Secrets | Secrets, credentials, or private data must never be committed. |
| Reproducibility | Environments should be easily reproducible from code. |
| Clear Validation | Validate the state before and after applying changes. |

## Scripting Standards

* Use Bash with `set -euo pipefail`.
* Use `#!/usr/bin/env bash` shebang.
* Print clear progress and status messages.
* Use `Makefile` for common entry points.
