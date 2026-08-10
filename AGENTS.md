# AGENTS.md

## Permanent ABBS rules

- Prefer an A-type ARexx door unless evidence requires another door type.
- A normal A-type door inherits the active node ARexx host.
- Do not add `ADDRESS` merely out of habit.
- Detect door mode from `ADDRESS()` and retain Shell mode where practical.
- Use documented/observed ABBS host calls.
- ABBS Host RC Handling:
  - RC 0 is normal success.
  - Nonzero RC is terminal by default.
  - Exception: if official ABBS documentation for a specific command explicitly
    defines a particular nonzero RC as a normal informational result, that exact
    RC may be handled locally and deliberately.
  - Do not generalize one command's informational RC to other commands.
  - Unknown nonzero RC values remain terminal.
  - Carrier-loss or transport-style failures remain terminal immediately.
  - After a terminal host failure, issue no further ABBS host calls.
- Do not hard-code node numbers unless the feature requires one.
- `NodeXConfig` and `NodeXMenu` are per-node.
- Never hard-code a universal door menu ordinal.
- Keep baseline caller-facing output within 80 columns.
- Do not invent ANSI/control sequences without evidence.
- Do not add an input pause unless the feature actually needs input.
- Host-side tests are not a substitute for AmigaOS/ABBS runtime validation.
- Remote Telnet validation is a separate release gate.

## Validation

```sh
make check
git diff --check
git status --short
```

Before packaging:

```sh
make aminet-check
```
