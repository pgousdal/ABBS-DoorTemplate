# ABBS A-type ARexx Door Model

```text
caller -> OPEN / NodeXMenu
       -> NodeXConfig: A ABBS:Doors/YourDoor.abbs
       -> ABBS starts ARexx with current node port as inherited host
       -> YourDoor.abbs
       -> WRITETEXT + OUTIMAGE
       -> EXIT returns to ABBS
```

Door-mode detection:

```rexx
currentHost = UPPER(ADDRESS())
doorMode = LEFT(currentHost, 11) = 'ABBS NODE #'
```

Do not hard-code an ABBS `ADDRESS` statement in the baseline A-type path.

RC 0 is normal success, and a nonzero host RC is terminal by default. An exact
nonzero RC may be handled locally only when official ABBS documentation defines
it as an informational result for that specific command. Unknown nonzero RC
values, carrier loss, and transport-style failures remain terminal. After a
terminal failure, issue no further ABBS host calls. `AGENTS.md` is authoritative.

A derived project can use this generic pattern after recording the command, RC,
meaning, and documentation source:

```rexx
/* Invoke the specific, documented query command. */

IF RC = 0 THEN DO
    /* normal success */
END
ELSE IF RC = documentedInformationalRC THEN DO
    /* normal documented alternative result */
END
ELSE EXIT RC
```

For example, research prompted by a derived ABBS door found official ABBS
documentation defining `USERNAME` RC 5 as "no active user." That is evidence
for handling RC 5 only for `USERNAME`; it is not a universal RC convention.

The template's `WRITETEXT` / `OUTIMAGE` output path still exits on any nonzero
RC unless official documentation for those exact calls establishes otherwise.
Do not retry or continue output after carrier loss.

Outside an active ABBS node, use Shell mode:

```text
rx YourDoor.abbs
echo $RC
```

Shell execution is useful but is not ABBS runtime validation.
