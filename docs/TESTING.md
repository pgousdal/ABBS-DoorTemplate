# Testing

## 1. Host-side

```sh
make check
```

## 2. AmigaOS Shell

```text
rx ABBS:Doors/YourDoor.abbs
echo $RC
```

## 3. Local ABBS

Register as A-type, invoke through `OPEN`, verify output and clean return.
Exercise every deliberately handled informational RC where practical, and
verify that unknown nonzero RC and transport failures stop later host calls.

## 4. Remote Telnet

Connect as a real remote caller and verify output, alignment, connection
survival, clean return, and a second invocation where relevant.

Host CI and Shell execution are not substitutes for runtime validation.
Host-side source checks cannot prove ABBS RC behavior.
