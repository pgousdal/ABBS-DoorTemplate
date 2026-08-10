# AGENTS.md

## Permanent ABBS rules

- Prefer an A-type ARexx door unless evidence requires another door type.
- A normal A-type door inherits the active node ARexx host.
- Do not add `ADDRESS` merely out of habit.
- Detect door mode from `ADDRESS()` and retain Shell mode where practical.
- Use documented/observed ABBS host calls.
- Treat every nonzero ABBS host RC as terminal; exit immediately.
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
