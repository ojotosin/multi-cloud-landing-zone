# Security Policy

Do not open a public issue for a vulnerability or exposed credential. Contact the repository owner through an approved private channel with the affected path, impact, reproduction details, and recommended containment.

## Controls

- Authenticate CI with workload identity federation or OIDC.
- Never commit cloud keys, populated `.tfvars`, plan files, or state.
- Encrypt and lock remote state and restrict access to it.
- Require reviewed plans and protected production environments.
- Run static analysis on every pull request.
- Use least-privilege deployment roles and separate plan from apply identities where practical.
- Rotate any credential immediately if it appears in history, logs, plans, or state outside its approved boundary.
