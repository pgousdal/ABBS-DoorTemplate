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

A nonzero host RC is terminal. Exit immediately so carrier loss or another
host error cannot cause further ABBS calls.

Outside an active ABBS node, use Shell mode:

```text
rx YourDoor.abbs
echo $RC
```

Shell execution is useful but is not ABBS runtime validation.
