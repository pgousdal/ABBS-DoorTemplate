# Aminet Packaging

Edit `scripts/config.sh` and replace Aminet metadata placeholders.

Build and validate:

```sh
make aminet-check
```

Outputs:

```text
dist/<PACKAGE>.lha
dist/<PACKAGE>.readme
dist/SHA256SUMS
```

Archive layout:

```text
<PACKAGE>/
    <DOOR_FILE>
    README
    LICENSE
    Docs/
        INSTALL
```

Packaging uses `jlha`; validation uses `lhasa`.
Review current Aminet conventions manually before submission.
