# Agent Safety Rules

## Modes
- **Hand:** You do it; agent only explains.
- **Pair:** You drive; review every line before it runs.
- **Delegate:** Agent works inside set permissions; you verify.

## Five Non-Negotiable Rules
1. Least privilege: agents get read-only access, never production admin keys.
2. Read every command before approving; never auto-approve destructive calls.
3. Commit and back up before any risky change.
4. Verify yourself: run tests and check the service.
5. Never paste secrets or tokens into chat.