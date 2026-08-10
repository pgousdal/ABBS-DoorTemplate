# Installation

Install one shared copy:

```text
ABBS:Doors/YourDoor.abbs
```

For each node that should expose the door:

1. append an A-type entry to its existing `NodeXConfig`;
2. count valid A/P/S entries from the top;
3. use that ordinal in the matching `NodeXMenu`.

Example:

```text
A    ABBS:Doors/YourDoor.abbs    ; Your Door
```

The ordinal is installation-specific. Never hard-code a universal menu number.
Do not overwrite a SysOp's existing node configuration.
