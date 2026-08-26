# Operating Model

## State boundaries

Use a separate state file for each cloud, environment, and foundation layer. Never place AWS, Azure, and GCP resources in one state file. Bootstrap state storage independently and protect it with encryption, versioning, logging, retention, and deletion safeguards.

## Deployment sequence

1. Bootstrap remote state and CI workload identity.
2. Deploy organization hierarchy from the cloud management boundary.
3. Deploy networking from the designated connectivity account, subscription, or project.
4. Deploy centralized security and logging services.
5. Test policies in the policy-staging hierarchy before broad attachment.
6. Vend workload accounts, subscriptions, or projects.
7. Deploy workloads through separate state and pipelines.

## Promotion and recovery

Promote the same reviewed module version through `dev`, `test`, `staging`, and `prod`. Preserve state version history, import out-of-band resources before managing them, use `moved` blocks when refactoring, and require separate approval for production destroys.

Schedule read-only plans at least daily for production foundations and route unexpected drift to the platform owner.
