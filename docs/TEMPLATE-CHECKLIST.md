# Template Customization Checklist

- [ ] choose project name
- [ ] rename `DoorName.abbs`
- [ ] update `DOOR_FILE`, `PACKAGE`, `VERSION`, `AMINET_TYPE`
- [ ] replace example door logic
- [ ] rewrite README
- [ ] replace Aminet placeholders
- [ ] review install text
- [ ] run `make check`

Before release:

```sh
grep -RniE 'DoorName|ABBSDoorTemplate|REPLACE-ME|YOUR NAME|YOUR EMAIL' .
```

Every remaining match must be intentional.
