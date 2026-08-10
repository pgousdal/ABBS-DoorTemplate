# Release Checklist

## Project identity

- [ ] rename `DoorName.abbs`
- [ ] update `scripts/config.sh`
- [ ] replace all template placeholders
- [ ] update README/changelog/license

## Host validation

- [ ] `make check`
- [ ] `git diff --check`
- [ ] clean status
- [ ] no generated artifacts tracked

## AmigaOS Shell

- [ ] Shell smoke test completed
- [ ] expected output observed
- [ ] expected RC observed

## local ABBS

- [ ] registered as A-type door
- [ ] invoked from active local ABBS node
- [ ] output visible
- [ ] formatting verified
- [ ] clean return to ABBS
- [ ] ABBS remains stable
- [ ] command-specific informational RC handling has documented evidence
- [ ] unknown nonzero RC values terminate without later host calls

## remote Telnet

- [ ] real remote caller
- [ ] output reaches terminal
- [ ] formatting readable
- [ ] connection remains alive
- [ ] clean return to ABBS
- [ ] second invocation works if applicable

## Aminet

- [ ] `make aminet-check`
- [ ] archive reviewed
- [ ] metadata reviewed
- [ ] no placeholders remain
- [ ] checksums verified

## Release

- [ ] version updated consistently
- [ ] runtime claims are evidence-based
- [ ] each accepted nonzero RC records command, RC, meaning, and source
- [ ] tag/release assets match validated artifacts
