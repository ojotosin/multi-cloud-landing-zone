# Contributing

## Change workflow

1. Create a short-lived feature branch.
2. Run `terraform fmt -recursive`.
3. Initialize and validate every changed module with `terraform init -backend=false` and `terraform validate`.
4. Run a security scan and review the complete Terraform plan.
5. Open a pull request describing purpose, affected clouds, security impact, cost impact, rollback, and test evidence.
6. Obtain approval from a platform owner and a security reviewer for production-impacting changes.

Do not commit credentials, generated plans, `.terraform/`, state files, crash logs, or populated backend configuration.

## Module contract

Every module must include pinned version constraints, typed inputs, documented outputs, deterministic naming, required governance metadata, secure defaults, a working composition, and no embedded cloud identifiers. Breaking changes require a migration note and a major release tag.
