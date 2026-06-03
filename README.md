# infrastructure

Open Data Lakehouse Lab infrastructure foundations.

## Purpose

The `infrastructure` repository contains shared infrastructure foundations for the Open Data Lakehouse Lab. It is responsible for local environment conventions, shared Docker Compose foundations, automation scripts, and Infrastructure as Code structures.

## Role in Open Data Lakehouse Lab

This repository serves as the base for all infrastructure-related tasks in the laboratory. It ensures consistency across different cloud-like local environments and provides the necessary tools for bootstrapping, validating, and cleaning up the infrastructure.

## Scope

The current scope (M0 - Foundation) is focused on:
* Local environment conventions.
* Shared Docker Compose structure.
* Shared automation scripts (Bash, Makefile).
* Shared Ansible structure.
* Shared OpenTofu/Terraform structure.
* Common documentation for infrastructure workflows.

## Repository structure

* `ansible/`: Ansible playbooks, roles, and inventories.
* `docker/`: Docker Compose configurations.
* `docs/`: Infrastructure documentation.
* `opentofu/`: OpenTofu environments and modules.
* `scripts/`: Shared automation scripts.
* `terraform/`: Terraform environments and modules.

## Makefile entry points

The `Makefile` provides common entry points for infrastructure management:

* `make bootstrap`: Prepare the local infrastructure foundation.
* `make validate`: Validate the local infrastructure foundation.
* `make clean`: Clean generated local infrastructure artifacts.

## Safety principles

* **Non-destructive**: Scripts and automation should avoid deleting user data.
* **No secrets**: Never commit secrets, credentials, or private data.
* **Idempotency**: Automation should be safe to run multiple times.
* **Local-first**: Development and validation should be possible without real cloud credentials.

## License

Unless otherwise noted:

- Software, scripts, Infrastructure as Code, SQL models, configuration files and executable assets are licensed under the [Apache License 2.0](LICENSE).
- Documentation, diagrams and written content are licensed under the [Creative Commons Attribution 4.0 International License](https://creativecommons.org/licenses/by/4.0/).

Original upstream datasets, when referenced, remain governed by their original source licenses and terms.
