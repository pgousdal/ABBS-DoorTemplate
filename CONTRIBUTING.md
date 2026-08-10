# Contributing

## Purpose

Changes to this repository should improve the reusable ABBS door baseline rather
than implement functionality belonging to one specific door.

Good contributions include ABBS integration and ARexx compatibility fixes,
generic safety or validation improvements, CI and Aminet packaging improvements,
documentation corrections, and portable testing infrastructure.

Features such as Last Callers parsing, weather or Wikipedia clients, Aminet
browsing, games, chat systems, specific BBS utilities, and application-specific
menus normally belong in a repository created from this template.

## Development principles

Keep the baseline small, evidence-based, and useful to multiple ABBS doors. The
A-type ARexx model is the baseline: inherit the active node host detected through
`ADDRESS()` and do not introduce a hard-coded `ADDRESS` statement without
evidence. Treat nonzero ABBS host RC values as terminal by default, and stop all
host calls after a terminal failure. `AGENTS.md` contains the authoritative RC
handling rule.

Before treating a nonzero RC as a normal informational result, a derived project
must record the command, documented RC, documented meaning, and source/evidence.
Prefer official ABBS documentation. Observation may justify investigation, but
must not silently become a generic template rule.

Do not hard-code node numbers or assume a universal menu ordinal. `NodeXConfig`
and `NodeXMenu` are per-node. Keep baseline caller-facing output safe for 80
columns. See `AGENTS.md` for the permanent ABBS design contract.

## Making changes

Start from a focused issue or clearly described problem. Preserve the minimal
door unless the change fixes a demonstrated baseline defect. Avoid unrelated
formatting or refactoring, and update documentation when behavior changes.

## Validation

Run:

```sh
make clean
make check
git diff --check
git status --short
```

Before packaging, run `make aminet-check` with both `jlha` and `lhasa`
available, then inspect the generated archive.

## Runtime validation

Host checks and CI do not prove AmigaOS or ABBS runtime compatibility. Changes
should progress through the project's evidence ladder:

1. host-side checks and CI;
2. an AmigaOS Shell smoke test;
3. a local ABBS A-type node;
4. a remote Telnet caller;
5. release and package validation.

Record which layers were actually tested.

## Pull requests

Keep pull requests focused, explain why the improvement belongs in the reusable
template, and report validation results and any layers not tested. Do not include
generated `dist/` content or `.lha` archives.

## Template-specific rules

Intentional placeholders are listed in `docs/TEMPLATE-CHECKLIST.md`. Do not
replace them in the template merely to make a placeholder search empty. Keep
packaging metadata driven by `scripts/config.sh` and the Aminet templates.
